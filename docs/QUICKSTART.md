# Quick start — download and chat (100M)

Weights are **not** in git. Use **Releases** + this folder’s Python tools.

## 1. Clone (docs + quickstart code)

```bash
git clone https://github.com/Cognitivephysics/cognitive-physics-friendship-bread.git
cd cognitive-physics-friendship-bread
```

## 2. Download release weights

**Release:** [thanksgiving-2026-100m](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases/tag/thanksgiving-2026-100m)

**Browser:** open the release → download `model.safetensors`, `config.json`, `tokenizer.json` into `weights/`.

**GitHub CLI:**

```bash
mkdir -p weights
gh release download thanksgiving-2026-100m \
  --repo Cognitivephysics/cognitive-physics-friendship-bread \
  -D weights \
  -p model.safetensors -p config.json -p tokenizer.json
```

**Verify** (optional): compare SHA256 to [STARTER_MANIFEST.json](../STARTER_MANIFEST.json).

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

Use `model.safetensors` + your JSONL (`User:` / `BREAD:` lines). Full trainer lives in the maintainer monorepo; tarball includes `native_training_checkpoint/model.pt` for PyTorch resume — see [THE_RECIPE.md](THE_RECIPE.md).

## Full reference implementation

Maintainers may use **CognitivePhysics-slm-v1** with `./joel bread` and `eval/chat.py`; behavior should match this quickstart for the same weights.