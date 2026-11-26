# Release assets (attach to GitHub Release, not git)

Tag: `thanksgiving-2026-100m`  
Title: `Cognitive Physics Friendship Bread 100M — Starter Batch`

Upload from local export:

```
~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/GROUNDMINDS-Friendship-Bread/Breadcrumb-100M/
```

Files:

- model.safetensors
- model-F16.gguf
- model-Q8_0.gguf
- model-Q4_K_M.gguf
- config.json
- tokenizer.json
- README.md (from Breadcrumb-100M folder)
- BREADCRUMB_MANIFEST.json

Optional second asset: full tarball  
`~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz`

Release notes (paste):

> Happy Thanksgiving. First public **starter batch** of Cognitive Physics Friendship Bread 100M (~98.7M params, CognitivePhysicsLM). **Safetensors** = continue training. **GGUF** = portable weight archives (not stock Ollama/llama.cpp). See `docs/BREAD_GGUF.md` and `docs/THE_RECIPE.md`. SHA256 in `STARTER_MANIFEST.json`.

**Do not** claim GGUF runs in Ollama without the custom arch port.