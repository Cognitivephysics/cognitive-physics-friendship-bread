# The Recipe — chat and continue training

## Chat

[QUICKSTART.md](QUICKSTART.md): download a **Release**, install deps, run `quickstart/bread_chat.py` on **your machine**.

Dialogue: `User:` / `BREAD:`. Try `temperature≈0.55`, `top_p≈0.92`.

## Ingredients

- `model.safetensors` **or** `native_training_checkpoint/model.pt` (in the starter tarball)
- `config.json`
- `tokenizer.json`

## Continue training

1. Download from a Thanksgiving release (files or tarball).
2. Load weights in PyTorch using `CognitivePhysicsLM` (see `quickstart/cognitive_physics_lm.py` + `config.json`).
3. Fine-tune on JSONL with `User:` / `BREAD:`; prefer assistant-only loss on `BREAD:` spans.

See [TRAINING_REPORT.md](TRAINING_REPORT.md) and `STARTER_MANIFEST.json`.

## Friendship bread analogy

| Day | ML analogue |
|-----|-------------|
| Feed starter | Continue SFT / curated JSONL |
| Divide & share | Release safetensors + manifest |
| Friend bakes | Fine-tune on their hardware |