# What each GitHub Release contains

Weights live on **Releases** only (not in git). Downloaders use GitHub’s servers — not a private computer.

| Tag | Assets |
|-----|--------|
| `thanksgiving-2026-3m` | `model.safetensors`, 3× GGUF, `config.json`, `tokenizer.json`, manifest, LICENSE, README, `FRIENDSHIP-BREAD-3M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-30m` | Same + `FRIENDSHIP-BREAD-30M-NATIVE-20261126.tar.gz` |
| `thanksgiving-2026-100m` | Same + `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz` |
| `v1.0.0-verified` | **Lean math (in git):** `verified-research/groundminds-conditional-balance-v2/` — source, Lake pins, `verification_certificate.txt`, `Paper1_Conditional_Balance.md`; optional ZIP on Releases |

SHA256: [`STARTER_MANIFEST.json`](STARTER_MANIFEST.json) (weights); GROUNDMINDS: [`verified-research/groundminds-conditional-balance-v2/RELEASE_MANIFEST.json`](verified-research/groundminds-conditional-balance-v2/RELEASE_MANIFEST.json). GGUF: [docs/BREAD_GGUF.md](docs/BREAD_GGUF.md).