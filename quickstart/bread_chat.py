#!/usr/bin/env python3
"""Minimal chat with Breadcrumb release weights (safetensors + config + tokenizer.json)."""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

import torch
from safetensors.torch import load_file

from cognitive_physics_lm import CognitivePhysicsLM
from simple_tokenizer import SimpleTokenizer

USER, ASSIST = "User:", "BREAD:"
_SLM_ECHO = re.compile(r"(?i)(?:\bin\s+)?(?:joel\s*-\s*slm|bread)\s*:\s*")


def _trim_reply(text: str) -> str:
    text = _SLM_ECHO.sub("", text.strip())
    for stop in ("\nUser:", "\nBREAD:", "\nuser:", " User:", " BREAD:"):
        if stop in text:
            text = text.split(stop, 1)[0].strip()
    return text.strip(" ,.;")


def load_bundle(weights_dir: Path) -> tuple[CognitivePhysicsLM, SimpleTokenizer]:
    cfg = json.loads((weights_dir / "config.json").read_text(encoding="utf-8"))
    tok_path = weights_dir / "tokenizer.json"
    if not tok_path.is_file():
        tok_path = weights_dir / "vocab.json"
    tok = SimpleTokenizer.from_vocab_json(tok_path)
    model = CognitivePhysicsLM(
        vocab_size=int(cfg["vocab_size"]),
        n_layers=int(cfg["layers"]),
        d_model=int(cfg["d_model"]),
        n_heads=int(cfg["heads"]),
        d_ff=int(cfg["d_ff"]),
        context_length=int(cfg["context_length"]),
        dropout=float(cfg.get("dropout") or 0.0),
    )
    st = load_file(str(weights_dir / "model.safetensors"), device="cpu")
    if "lm_head.weight" not in st and cfg.get("tie_embeddings", True):
        st = dict(st)
        st["lm_head.weight"] = st["token_emb.weight"]
    model.load_state_dict(st, strict=True)
    device = torch.device("mps" if torch.backends.mps.is_available() else "cpu")
    model.to(device)
    model.eval()
    return model, tok


def turn_prefix(history: list[tuple[str, str]]) -> str:
    parts: list[str] = []
    for role, text in history:
        tag = USER if role == "user" else ASSIST
        parts.append(f"{tag} {text}")
    if not history or history[-1][0] == "assistant":
        return "\n".join(parts) + ("\n" if parts else "")
    return "\n".join(parts) + f"\n{ASSIST}"


def generate(
    model: CognitivePhysicsLM,
    tok: SimpleTokenizer,
    ctx: str,
    max_new: int,
    *,
    temperature: float,
    top_p: float,
) -> str:
    dev = next(model.parameters()).device
    bos = tok.stoi.get("<bos>", 1)
    ids = torch.tensor([[bos] + tok.encode(ctx, add_bos_eos=False)], device=dev)
    eos = tok.stoi.get("<eos>", 2)
    out = model.generate(
        ids,
        max_new,
        temperature=temperature,
        top_p=top_p if temperature > 0 else None,
        repetition_penalty=1.05,
        eos_id=eos,
    )
    new_ids = out[0, ids.shape[1] :].tolist()
    return _trim_reply(tok.decode(new_ids))


def main() -> None:
    ap = argparse.ArgumentParser(description="Chat with Cognitive Physics Friendship Bread (100M)")
    ap.add_argument(
        "--weights-dir",
        type=Path,
        default=Path("weights"),
        help="Folder with model.safetensors, config.json, tokenizer.json",
    )
    ap.add_argument("--max-tokens", type=int, default=128)
    ap.add_argument("--temperature", type=float, default=0.55)
    ap.add_argument("--top-p", type=float, default=0.92)
    ap.add_argument("--prompt", type=str, default="", help="Single turn; default interactive")
    args = ap.parse_args()
    wd = args.weights_dir.expanduser().resolve()
    for name in ("model.safetensors", "config.json"):
        if not (wd / name).is_file():
            raise SystemExit(f"Missing {wd / name} — download from GitHub Releases (thanksgiving-2026-3m / 30m / 100m)")
    model, tok = load_bundle(wd)
    params = sum(p.numel() for p in model.parameters())
    print(f"CognitivePhysicsLM loaded — {params:,} params on {next(model.parameters()).device}", flush=True)

    def one_turn(user: str) -> None:
        history: list[tuple[str, str]] = [("user", user.strip())]
        reply = generate(
            model,
            tok,
            turn_prefix(history),
            args.max_tokens,
            temperature=args.temperature,
            top_p=args.top_p,
        )
        print(f"{ASSIST} {reply}\n", flush=True)

    if args.prompt.strip():
        one_turn(args.prompt)
        return
    print("Type a message (empty line or Ctrl-D to quit). Format: User:/BREAD: dialogue.\n", flush=True)
    try:
        while True:
            try:
                line = input(f"{USER} ").strip()
            except EOFError:
                break
            if not line:
                break
            one_turn(line)
    except KeyboardInterrupt:
        print()


if __name__ == "__main__":
    main()