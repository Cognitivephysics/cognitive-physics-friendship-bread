# Release assets (GitHub Releases only — not in git)

Each tag ships **per-file weights** plus an optional **starter tarball** (`native_training_checkpoint/`, `model.pt`, safetensors, config, tokenizer).

| Tag | Per-file assets | Tarball on release |
|-----|-----------------|-------------------|
| `thanksgiving-2026-3m` | `model.safetensors`, 3× GGUF, `config.json`, `tokenizer.json`, README, manifest, LICENSE | `FRIENDSHIP-BREAD-3M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-30m` | same pattern | `FRIENDSHIP-BREAD-30M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-100m` | same pattern | `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz` |

Local export roots:

```
~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/GROUNDMINDS-Friendship-Bread/Breadcrumb-{3M,30M,100M}/
```

**SHA256:** `STARTER_MANIFEST.json` (weights + tarballs).

**GGUF:** portable archives only — not stock Ollama/llama.cpp ([docs/BREAD_GGUF.md](docs/BREAD_GGUF.md)).