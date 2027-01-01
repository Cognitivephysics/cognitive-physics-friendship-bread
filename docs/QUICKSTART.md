# Quick start — download and chat

![Pick a release and run locally](assets/thanksgiving-chase.png)

Weights are **not** in git. Use **Releases** + this folder’s Python tools (tags: `thanksgiving-2026-3m`, `thanksgiving-2026-30m`, `thanksgiving-2026-100m`, `fully-baked-p10m-step-120450`).

## 1. Clone (docs + quickstart code)

```bash
git clone https://github.com/Cognitivephysics/cognitive-physics-friendship-bread.git
cd cognitive-physics-friendship-bread
```

## 2. Download release weights

**Pick one release:**

| Size | Tag |
|------|-----|
| 3M | [thanksgiving-2026-3m](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-3m) |
| 30M | [thanksgiving-2026-30m](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-30m) |
| 100M | [thanksgiving-2026-100m](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-100m) |
| ~10M **Fully Baked** | [fully-baked-p10m-step-120450](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/fully-baked-p10m-step-120450) |
| ~10M **New Year's Edition** | [**cognitive-physics-p10-new-years-model**](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model) → [cp-p10-new-years-v1-step-8500](https://github.com/Cognitivephysics/cognitive-physics-p10-new-years-model/releases/tag/cp-p10-new-years-v1-step-8500) (`Cognitive Physics:` lane) |

**Browser:** open the release → download `model.safetensors`, `config.json`, `tokenizer.json` into `weights/`.

**GitHub CLI:**

```bash
mkdir -p weights
gh release download fully-baked-p10m-step-120450 \
  --repo Cognitivephysics/cognitive-physics-friendship-bread \
  -D weights \
  -p model.safetensors -p config.json -p tokenizer.json
```

(Thanksgiving tags: use `thanksgiving-2026-100m` or `thanksgiving-2026-3m` instead of `fully-baked-p10m-step-120450`.)

**Verify** (optional): compare SHA256 to [STARTER_MANIFEST.json](../STARTER_MANIFEST.json) (`breadcrumbs.fully_baked_p10m` for this tag; Thanksgiving tags use `breadcrumbs.3m` / `30m` / `100m`).

## 3. Install deps

```bash
python3 -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r quickstart/requirements.txt
```

## 4. Chat

```bash
python quickstart/bread_chat.py --weights-dir weights
```

One-shot:

```bash
python quickstart/bread_chat.py --weights-dir weights --prompt "What is cognitive physics?"
```

Tips:

- Dialogue format is **`User:`** / **`BREAD:`** (same as training).
- Default sampling: `temperature=0.55`, `top_p=0.92` (often better than greedy).

## What does *not* work yet

| Tool | Status |
|------|--------|
| **Ollama / stock llama.cpp on GGUF** | Not yet — custom arch ([BREAD_GGUF.md](BREAD_GGUF.md)) |
| **`git clone` only** | No weights — use Releases |
| **HF `transformers` AutoModel** | Not a HF checkpoint — use safetensors + this quickstart |

## Continue training

Use `model.safetensors` + your JSONL (`User:` / `BREAD:` lines). Tarballs include `native_training_checkpoint/model.pt` — see [THE_RECIPE.md](THE_RECIPE.md).