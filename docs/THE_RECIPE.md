# The Recipe — train, resume, and chat

## Ingredients (100M release)

1. Download **Release** assets into a folder `BREAD_FULL/`
2. Required: `model.pt` or `model.safetensors`, `vocab.json` or `tokenizer.json`, `config.json`

## Inference (PyTorch — supported today)

**Public quick path (no monorepo):** [QUICKSTART.md](QUICKSTART.md) — `quickstart/bread_chat.py` + Release `model.safetensors`.

The full reference implementation lives in the **Cognitive Physics SLM** monorepo (local development). Minimal steps after you have the training repo:

```bash
# Copy release native checkpoint
mkdir -p joel-lm/models-FRIENDSHIP-BREAD-P100M/BREAD_FULL
cp native_training_checkpoint/model.pt joel-lm/models-FRIENDSHIP-BREAD-P100M/BREAD_FULL/
cp native_training_checkpoint/vocab.json joel-lm/models-FRIENDSHIP-BREAD-P100M/BREAD_FULL/

cd CognitivePhysics-slm-v1
./joel bread
```

Dialogue: type a line; model continues as `BREAD:`.

**Decode hints:** sampling (temp ~0.55) often beats greedy; multi-turn follow-ups work for “explain …” style prompts.

## Continue training (starter batch)

1. Start from `model.safetensors` or `model.pt` in `native_training_checkpoint/`
2. Train on your JSONL with `User:` / `BREAD:` lines (same as export corpus schema)
3. Use **assistant-only loss** on `BREAD:` tokens when using the reference trainer

Corpus for replication: scrub policy documented in release notes; request `CP_CORPUS_V2_CLEAN` manifest hash from `STARTER_MANIFEST.json`.

## Export your fork

```bash
./joel friendship-bread export-breadcrumbs
```

Produces safetensors + GGUF archives (portable, not Ollama-ready—see [BREAD_GGUF.md](BREAD_GGUF.md)).

## 10-day friendship bread analogy

| Day | ML analogue |
|-----|-------------|
| Feed starter | Continue SFT / curated JSONL |
| Divide & share | Release safetensors + manifest |
| Friend bakes | Fine-tune on their machine |