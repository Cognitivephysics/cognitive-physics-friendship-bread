# GGUF — portable archives, not Ollama bundles

Friendship Bread release **GGUF** files (`model-F16.gguf`, `model-Q8_0.gguf`, `model-Q4_K_M.gguf`) are:

- **GGUF specification** containers of `CognitivePhysicsLM` tensors + metadata  
- **Convenient for download, checksum, and future native loaders**

They are **not**:

- Runnable in **stock llama.cpp** without a `cognitive_physics_lm` architecture implementation  
- **Ollama** models (no Modelfile / GGUF import path today)

## What to use instead

| Goal | File |
|------|------|
| Fine-tune / research | `model.safetensors` |
| Resume in PyTorch trainer | `native_training_checkpoint/model.pt` |
| Smallest archive for mirroring | `model-Q4_K_M.gguf` (some layers may fall back to F16 internally during export) |
| Best size/quality tradeoff | `model-Q8_0.gguf` |

## Roadmap

Tensor layout is documented in `config.json` + safetensors keys (`token_emb.weight`, `blocks.layers.*`, …). A future llama.cpp port will map these to ggml ops.

Until then: **GGUF = how we ship the loaf; safetensors = the living starter.**