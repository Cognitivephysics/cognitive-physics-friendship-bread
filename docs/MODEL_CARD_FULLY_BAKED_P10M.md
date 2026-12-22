# Fully Baked Friendship Bread

**Cognitive Physics Friendship Bread — Breadcrumb lineup**  
Thanksgiving 2026 starter batch · GROUNDMINDS

## What this is

A **starter batch** of weights — not a finished intelligence and not a claim about consciousness or unified field theory proved in chat.

- **Role:** P-10M · Breadcrumbs v016 + My notes + CHERO + Unification (all-downloads Seagate)
- **Profile:** `p10m_all_downloads` (P-10M)
- **Dialogue format:** `User:` / `BREAD:`
- **Parameters (approx.):** ~10M

## Training

- Warm-started from grow-lab `M1_BOOK` for this profile.
- SFT on Cognitive Physics dialogue JSONL (v2_clean scrubbed canon when frozen manifest present).
- See `corpus_pointer.json` and repo `joel-lm/corpus/manifests/CP_CORPUS_V2_CLEAN.json`.

## Bundled files

| File | Purpose |
|------|---------|
| `model.pt` | Checkpoint weights |
| `vocab.json` | Tokenizer |
| `SEAL.json` | Promotion metadata |
| `architecture.yaml` | Layer dims |
| `training_config.json` | SFT run pointers |

## Use locally

```bash
./joel chat --raw --ckpt-dir <path-to-this-bundle>
# or default if promoted: ./joel bread
```

## License

See repository `LICENSE` at release tag (to be set at publish time).

---

*Made from scratch. Given in gratitude. Grown through discovery.*
