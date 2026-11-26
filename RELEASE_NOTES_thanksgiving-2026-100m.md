Happy Thanksgiving.

First public **starter batch** of **Cognitive Physics Friendship Bread — Breadcrumb 100M** (~98.7M parameters, **CognitivePhysicsLM** architecture).

| Asset | Use |
|-------|-----|
| `model.safetensors` | Continue training / PyTorch inference (see [THE_RECIPE](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/blob/main/docs/THE_RECIPE.md)) |
| `native_training_checkpoint/` (in full tarball) | `model.pt` + vocab + SEAL for monorepo resume |
| `model-F16.gguf`, `model-Q8_0.gguf`, `model-Q4_K_M.gguf` | **Portable weight archives** — not stock Ollama or llama.cpp ([BREAD_GGUF](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/blob/main/docs/BREAD_GGUF.md)) |

**Verify downloads:** SHA256 in [`STARTER_MANIFEST.json`](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/blob/main/STARTER_MANIFEST.json) on `main`.

**Literature → Data → Learning → Weights → Shared discovery.**

The starter is ours. What grows from it is yours.