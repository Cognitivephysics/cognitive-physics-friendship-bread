#!/usr/bin/env python3
"""Word-level tokenizer for CognitivePhysicsLM."""
from __future__ import annotations

import json
import re
from pathlib import Path

PAD, BOS, EOS, UNK = "<pad>", "<bos>", "<eos>", "<unk>"


class SimpleTokenizer:
    def __init__(self, vocab: dict[str, int]):
        self.stoi = vocab
        self.itos = {i: t for t, i in vocab.items()}

    @staticmethod
    def _tokenize(text: str) -> list[str]:
        return re.findall(r"[A-Za-z0-9]+|[.,;:!?\-=]+", text.lower())

    def encode(self, text: str, *, add_bos_eos: bool = True) -> list[int]:
        unk_id = self.stoi.get(UNK, 3)
        toks = [self.stoi.get(t, unk_id) for t in self._tokenize(text)]
        if add_bos_eos:
            return [self.stoi.get(BOS, 1)] + toks + [self.stoi.get(EOS, 2)]
        return toks

    def decode(self, ids: list[int]) -> str:
        skip = {self.stoi.get(PAD, 0), self.stoi.get(BOS, 1), self.stoi.get(EOS, 2), self.stoi.get(UNK, 3)}
        return " ".join(self.itos[i] for i in ids if i not in skip)

    @classmethod
    def from_vocab_json(cls, path: Path) -> SimpleTokenizer:
        data = json.loads(path.read_text(encoding="utf-8"))
        if "vocab" in data:
            return cls(data["vocab"])
        return cls(data)