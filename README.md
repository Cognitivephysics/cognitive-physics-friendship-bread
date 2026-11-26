# Cognitive Physics Friendship Bread

**A starter batch of intelligence.** Made from scratch. Meant to be shared.

*Thanksgiving 2026 — Breadcrumb lineup (3M · 30M · 100M)*

Made from scratch. Given in gratitude. Grown through discovery.

---

## What this is

**Cognitive Physics Friendship Bread** is a family of small language models trained from scratch on curated Cognitive Physics dialogue (`User:` / `BREAD:`). They are **starter batches**—weights and recipes for study, fine-tuning, and independent research—not claims about consciousness or a finished theory of mind and matter.

| Model | Role | Release status |
|--------|------|----------------|
| **Friendship Bread 3M** | First starter | Weights in [Releases](../../releases) |
| **Friendship Bread 30M** | Expanded starter | Coming when training completes |
| **Friendship Bread 100M** | Canon-scale starter | **[Releases](../../releases)** — default chat weights |

## Download (100M)

See **[Releases](../../releases)** for:

- `model.safetensors` — continue training
- `model-F16.gguf` / `model-Q8_0.gguf` / `model-Q4_K_M.gguf` — portable archives
- `config.json`, `tokenizer.json`
- `native_training_checkpoint/` — PyTorch resume bundle

**Recommended:** `model-Q8_0.gguf` for balance of size and precision; `model.safetensors` if you plan to fine-tune.

### llama.cpp note

These checkpoints use the custom **CognitivePhysicsLM** architecture. Stock `llama.cpp` does not load them yet. For inference today, use the **safetensors** or **native checkpoint** with the [CognitivePhysics-slm-v1](https://github.com/) training/eval code (`./joel bread`), or wait for a `cognitive_physics_lm` llama.cpp port.

## Train / chat locally (full stack)

Organization: **[Cognitivephysics](https://github.com/Cognitivephysics)** on GitHub.

Clone the development repo that built these weights, copy release assets into `joel-lm/models-FRIENDSHIP-BREAD-P100M/BREAD_FULL/`, then:

```bash
./joel bread
```

## Scientific stance

- **Measure first, explain second.**
- No unverified capability claims.
- Share the **means** of discovery, not only its products.

## Friendship bread tradition

Friendship bread is shared as a **starter culture**—nurtured over time, then divided so others can bake and pass it on. NPR’s [*The Salt* (2017)](https://www.npr.org/sections/thesalt/2017/12/31/562868016/the-friendship-bread-project-can-baking-promote-unity-in-a-divided-world) described it as a chain of generosity through food. We borrow that spirit for weights: **GGUF is easy to consume; safetensors is the starter to grow your own.**

## License

MIT — see [LICENSE](LICENSE).

---

*Cognitive Physics Friendship Bread — November 26, 2026*