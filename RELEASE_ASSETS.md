# What each GitHub Release contains

Weights live on **Releases** only (not in git). Downloaders use GitHub’s servers — not a private computer.

| Tag | Assets |
|-----|--------|
| `thanksgiving-2026-3m` | `model.safetensors`, 3× GGUF, `config.json`, `tokenizer.json`, manifest, LICENSE, README, `FRIENDSHIP-BREAD-3M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-30m` | Same + `FRIENDSHIP-BREAD-30M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-100m` | Same + `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz` |
| `fully-baked-p10m-step-120450` | **Chat:** `model.safetensors`, `config.json`, `tokenizer.json`. **Native:** `model.pt`, `vocab.json`. `BREADCRUMB_MANIFEST.json` (on the release), tarball `FULLY-BAKED-P10M-NATIVE-20261222.tar.gz` |

SHA256 (verify after download): [`STARTER_MANIFEST.json`](STARTER_MANIFEST.json) — Thanksgiving sizes under `breadcrumbs.3m` / `30m` / `100m`; Fully Baked under `breadcrumbs.fully_baked_p10m`. Per-release `BREADCRUMB_MANIFEST.json` is attached on each GitHub Release only.

GGUF: [docs/BREAD_GGUF.md](docs/BREAD_GGUF.md).