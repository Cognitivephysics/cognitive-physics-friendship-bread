# What each GitHub Release contains

Weights live on **Releases** only (not in git). Downloaders use GitHub’s servers — not a private computer.

| Tag | Assets |
|-----|--------|
| `thanksgiving-2026-3m` | `model.safetensors`, 3× GGUF, `config.json`, `tokenizer.json`, manifest, LICENSE, README, `FRIENDSHIP-BREAD-3M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-30m` | Same + `FRIENDSHIP-BREAD-30M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-100m` | Same + `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz` |
| `fully-baked-p10m-step-120450` | `model.pt`, tokenizer bundle, manifest — P-10M Fully Baked (when published) |

SHA256: [`STARTER_MANIFEST.json`](STARTER_MANIFEST.json). GGUF: [docs/BREAD_GGUF.md](docs/BREAD_GGUF.md).