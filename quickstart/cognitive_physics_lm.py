#!/usr/bin/env python3
"""CognitivePhysicsLM — decoder-only Transformer (release reference copy)."""
from __future__ import annotations

import torch
import torch.nn as nn
import torch.nn.functional as F


class CognitivePhysicsLM(nn.Module):
    def __init__(
        self,
        *,
        vocab_size: int = 8000,
        n_layers: int = 6,
        d_model: int = 256,
        n_heads: int = 4,
        d_ff: int = 1024,
        context_length: int = 256,
        dropout: float = 0.0,
    ):
        super().__init__()
        self.context_length = context_length
        self.n_layers = n_layers
        self.d_model = d_model
        self.token_emb = nn.Embedding(vocab_size, d_model)
        self.pos_emb = nn.Embedding(context_length, d_model)
        layer = nn.TransformerEncoderLayer(
            d_model=d_model,
            nhead=n_heads,
            dim_feedforward=d_ff,
            dropout=dropout,
            activation="gelu",
            batch_first=True,
            norm_first=True,
        )
        self.blocks = nn.TransformerEncoder(layer, num_layers=n_layers, enable_nested_tensor=False)
        self.ln_f = nn.LayerNorm(d_model)
        self.lm_head = nn.Linear(d_model, vocab_size, bias=False)
        self.lm_head.weight = self.token_emb.weight

    def forward(self, idx: torch.Tensor) -> torch.Tensor:
        b, t = idx.shape
        if t > self.context_length:
            raise ValueError(f"sequence length {t} exceeds context {self.context_length}")
        pos = torch.arange(0, t, device=idx.device).unsqueeze(0)
        x = self.token_emb(idx) + self.pos_emb(pos)
        mask = torch.triu(torch.ones(t, t, device=idx.device), diagonal=1).bool()
        x = self.blocks(x, mask=mask)
        x = self.ln_f(x)
        return self.lm_head(x)

    @torch.no_grad()
    def generate(
        self,
        idx: torch.Tensor,
        max_new_tokens: int,
        *,
        temperature: float = 0.0,
        top_p: float | None = None,
        repetition_penalty: float = 1.0,
        eos_id: int | None = None,
        rep_window: int = 64,
    ) -> torch.Tensor:
        for _ in range(max_new_tokens):
            ctx = idx[:, -self.context_length :]
            logits = self(ctx)[:, -1, :].clone()
            if repetition_penalty != 1.0:
                recent = idx[0, -max(8, rep_window) :].tolist()
                for tid in recent:
                    logits[0, tid] /= repetition_penalty
            if temperature > 0:
                logits = logits / temperature
                probs = torch.softmax(logits, dim=-1)
                if top_p is not None and 0 < top_p < 1:
                    sorted_probs, sorted_idx = torch.sort(probs, descending=True)
                    cum = torch.cumsum(sorted_probs, dim=-1)
                    mask = cum - sorted_probs > top_p
                    sorted_probs[mask] = 0
                    sorted_probs = sorted_probs / sorted_probs.sum()
                    pick = torch.multinomial(sorted_probs, 1)
                    next_id = sorted_idx.gather(-1, pick)
                else:
                    next_id = torch.multinomial(probs, 1)
            else:
                next_id = torch.argmax(logits, dim=-1, keepdim=True)
            idx = torch.cat([idx, next_id], dim=1)
            if eos_id is not None and int(next_id.item()) == eos_id:
                break
        return idx