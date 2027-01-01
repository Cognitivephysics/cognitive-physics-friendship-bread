# Cognitive Physics Friendship Bread

![From-scratch SLM — Thanksgiving 2026](docs/assets/hero-from-scratch-banner.png)

**A starter batch of intelligence.**  
Made from scratch. Shared in gratitude. Built to grow.

**Thanksgiving — November 26, 2026** · **Fully Baked — December 22, 2026** · **New Year — January 1, 2027**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

![Fully Baked Friendship Bread](docs/assets/fully-baked-christmas-2026-banner.png)

**[Fully Baked Friendship Bread](docs/FULLY_BAKED_FRIENDSHIP_BREAD_P10M.md)** (~10M, release [**`fully-baked-p10m-step-120450`**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/fully-baked-p10m-step-120450)) — story: [Three days before Christmas](docs/STORY_THREE_DAYS_BEFORE_CHRISTMAS.md)

![Cognitive Physics P10 New Years Model](docs/assets/new-year-2027-banner.png)

**[Cognitive Physics P10 New Years Model](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model)** (~10M, release [**`cp-p10-new-years-v1-step-8500`**](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model/releases/tag/cp-p10-new-years-v1-step-8500)) — story: [Happy 2027](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model/blob/main/docs/STORY_HAPPY_2027.md) · [sibling doc](docs/NEW_YEAR_P10_SIBLING.md)

| Occasion | Repo / release | Format |
|----------|----------------|--------|
| Thanksgiving Breadcrumbs 3M / 30M / 100M | [**This repo — Releases**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases) | `User:` / `BREAD:` |
| Fully Baked P-10M | [**`fully-baked-p10m-step-120450`**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/fully-baked-p10m-step-120450) | `User:` / `BREAD:` |
| **New Year's Edition P-10M** | [**`cognitive-physics-p10-new-years-model`**](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model) → [**`cp-p10-new-years-v1-step-8500`**](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model/releases/tag/cp-p10-new-years-v1-step-8500) | `User:` / `Cognitive Physics:` |

---

## Happy Thanksgiving

After more than a year of independent authorship, scientific exploration, and computational experimentation, we introduce **Cognitive Physics Friendship Bread**—small language models trained **from scratch** on a curated corpus derived from the Cognitive Physics body of work.

Inspired by [friendship bread](https://www.npr.org/sections/thesalt/2017/12/31/562868016/the-friendship-bread-project-can-baking-promote-unity-in-a-divided-world), these weights are **starter batches**, not finished products.

**Literature → Data → Learning → Weights → Shared discovery.**

The first **Breadcrumb** lineup:

| Model | Params (approx.) | Role | Thanksgiving 2026 release |
|--------|------------------|------|-------------------------|
| **Breadcrumb 3M** | ~3M | First starter | [**thanksgiving-2026-3m**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-3m) |
| **Breadcrumb 30M** | ~30M | Expanded starter | [**thanksgiving-2026-30m**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-30m) |
| **Breadcrumb 100M** | **~98.7M** | Canon-scale starter | [**thanksgiving-2026-100m**](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-100m) |

Architecture: **`CognitivePhysicsLM`** (custom decoder, not a fine-tune of a public foundation model).  
Dialogue format: `User:` / `BREAD:`

> *This is not the conclusion of a theory. It is the beginning of an experiment that others are invited to continue.*  
> *The starter is ours. What grows from it is yours.*

---

## Download

**[Releases](../../releases)** — each tag includes:

- `model.safetensors` — **continue training** (starter)
- `model-F16.gguf` / `model-Q8_0.gguf` / `model-Q4_K_M.gguf` — **portable weight archives**
- `config.json`, `tokenizer.json`
- **`FRIENDSHIP-BREAD-*-NATIVE-20261126.tar.gz`** — full starter (`native_training_checkpoint/model.pt`, safetensors, config, tokenizer)

**Recommended download:** `model-Q8_0.gguf` for size/precision balance, or `model.safetensors` to fine-tune.

### GGUF and Ollama

GGUF files here are **spec-compliant portable archives** of learned weights. They are **not** immediately runnable in stock **llama.cpp** or **Ollama** because `CognitivePhysicsLM` is a **custom architecture**. See [docs/BREAD_GGUF.md](docs/BREAD_GGUF.md).

For chat today: use **safetensors** with **[Quick start](docs/QUICKSTART.md)** (`quickstart/bread_chat.py`), or the native PyTorch checkpoint in [docs/THE_RECIPE.md](docs/THE_RECIPE.md).

### Try it in three commands

```bash
git clone https://github.com/Cognitivephysics/cognitive-physics-friendship-bread.git && cd cognitive-physics-friendship-bread
gh release download fully-baked-p10m-step-120450 \
  --repo Cognitivephysics/cognitive-physics-friendship-bread \
  -D weights -p model.safetensors -p config.json -p tokenizer.json
pip install -r quickstart/requirements.txt && python quickstart/bread_chat.py --weights-dir weights
```

Prefer the Thanksgiving 100M starter? Swap the tag for `thanksgiving-2026-100m`.

(See [docs/QUICKSTART.md](docs/QUICKSTART.md) if you don’t use `gh`.)

---

## Documentation

| Doc | Purpose |
|-----|---------|
| **[docs/QUICKSTART.md](docs/QUICKSTART.md)** | **Download + chat in minutes** |
| [docs/MODEL_CARD.md](docs/MODEL_CARD.md) | Architecture, params, limits |
| [docs/TRAINING_REPORT.md](docs/TRAINING_REPORT.md) | Corpus, steps, metrics (honest) |
| [docs/BREADCRUMB_LINEAGE.md](docs/BREADCRUMB_LINEAGE.md) | 3M / 30M / 100M tree |
| [docs/NEW_YEAR_P10_SIBLING.md](docs/NEW_YEAR_P10_SIBLING.md) | **New Year's Edition** (separate repo + release) |
| [docs/THE_RECIPE.md](docs/THE_RECIPE.md) | Train + infer reproduction |
| [STARTER_MANIFEST.json](STARTER_MANIFEST.json) | Hashes, versions, license |
| [RELEASE_ASSETS.md](RELEASE_ASSETS.md) | What each Release contains |

Related org repo: [The-Laws-of-Cognitive-Physics-Books](https://github.com/Cognitivephysics/The-Laws-of-Cognitive-Physics-Books) (literature).

**For visitors:** everything runs on **your** computer after you download from [Releases](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases). This repository does not open a connection to the publisher’s machine.

---

## Scientific stance

- **Measure first, explain second.**
- No unverified capability claims.
- Share the **means** of discovery, not only its products.

Long-term aim: study how intelligence **learns, adapts, and persists**—connections between mind and matter through mathematics, physics, and computation.

## License

MIT — [LICENSE](LICENSE).

---

*Cognitive Physics Friendship Bread · [Cognitivephysics](https://github.com/Cognitivephysics)*