# Model card — Breadcrumb 100M (primary release)

**Product:** Cognitive Physics Friendship Bread  
**Checkpoint family:** Breadcrumb-100M  
**Architecture:** `CognitivePhysicsLM`  
**License:** MIT  

## Summary

Decoder-only transformer with **learned absolute position embeddings**, **Pre-LN** blocks (`norm_first=True`), **GELU** FFN, **tied input/output embeddings**. Trained from random init through M0 → M1 book LM → dialogue SFT on Cognitive Physics `User:` / `BREAD:` JSONL—not fine-tuned from Llama/Qwen/GPT.

## Parameters

| Field | Value |
|--------|--------|
| **P_actual** | 98,681,088 (~99M marketed) |
| **d_model** | 768 |
| **layers** | 13 |
| **heads** | 12 |
| **d_ff** | 3072 |
| **context_length** | 512 tokens |
| **vocab_size** | 8,000 (word-level SimpleTokenizer) |
| **dropout** | 0.0 (inference) |

## Intended use

- Local Q&A about Cognitive Physics themes present in training dialogue
- Research: weight inspection, continued SFT, architecture experiments
- **Not** general web knowledge, tool use, or scientific proof in chat

## Limitations

- Custom arch → **no stock llama.cpp / Ollama** without future port
- Training data includes scrubbed dialogue; known historical boilerplate reduced in v2_clean corpus but not zero
- SFT retention gates were not always met (`retention_ok: false` on some runs); deployed `BREAD_FULL` is best-effort promoted checkpoint
- Greedy decode often weak; sampling + dialogue context helps (see recipe)

## Training data (summary)

- v2_clean frozen dialogue (`friendship_bread_full_v2_clean`, `cp_master_v2_clean`) — see `STARTER_MANIFEST.json`
- Assistant-only loss on `BREAD:` spans in later corrective packs
- No raw PDF bytes in loss (chunked JSONL only)

## Evaluation (reported, not benchmark claims)

From `TRAIN-FRIENDSHIP-BREAD-P100-SFT` (seed 42, validation split):

- M1 reference L_val @ step 0: **3.9308**
- Best promoted SFT step in curve: **STEP-002400**, L_val **4.7745** (`retention_ok: false`)

Current `BREAD_FULL` may warm from SFT-v2 STEP-001000 on cleaner pack—see SEAL in release `native_training_checkpoint/`.

## Files in release

See [RELEASE_ASSETS.md](../RELEASE_ASSETS.md) and per-file SHA256 in `STARTER_MANIFEST.json`.