# Training report (Friendship Bread — honest snapshot)

![Train → improve → share the next batch](assets/friendship-bread-ai-lab.png)

**Report date:** 2026-11-26  
**Scope:** Breadcrumb lineup training on local Cognitive Physics SLM stack  

This is a **process report**, not a leaderboard claim.

## Corpus pipeline

| Stage | Artifact |
|--------|-----------|
| Raw dialogue | `friendship_bread_dialogue_100000`, package ingest, merged SFT |
| v2 scrub + dedupe | `CP_CORPUS_V2_CLEAN` manifest (`version: 20261126`) |
| Full SFT path | `friendship_bread_full_v2_clean.jsonl` (~37,466 lines) |
| Ladder master | `cp_master_v2_clean.jsonl` (~26,993 lines) |

Scrub removes progress metadata, footer leaks, symbol soup, and near-dedupes.

## 100M training path

| Phase | Steps (profile default) | Warm start |
|--------|-------------------------|------------|
| M0 boot | 35,000 | random init |
| M1 book LM | 70,000 | M0 |
| Friendship SFT | 4,800 (checkpoints every 400) | M1_BOOK |
| SFT-v2 corrective | 1,000+ | BREAD_FULL |

**Hardware:** Apple Silicon, CPU training (`JOEL_FORCE_CPU=1`) for stability on local runs.

**Optimizer checkpoint:** Release ships **inference weights** (`model.pt` / safetensors). **Optimizer state** is not in the public starter pack unless explicitly added in a future `native_training_checkpoint+optimizer` asset.

## Metrics on record (P-100 SFT seed 42)

| Step | L_val (frozen validation split) |
|------|----------------------------------|
| 0 | 3.9308 |
| 2400 | 4.7745 |
| 4800 | 4.8623 |

Promotion policy used lowest step in retention window; several runs report `retention_ok: false`—weights are shared for **experimentation**, not certified regression-free.

## 3M / 30M status

- **3M:** SFT from `models/M1_BOOK`; export from `M_SFT` (~3M params); v2 retrain in progress
- **30M:** SFT not yet promoted to `BREAD_FULL`

## Repro (local monorepo)

```bash
./joel friendship-bread freeze-corpus
./joel friendship-bread sft --profile p100m --retrain
./joel friendship-bread export-breadcrumbs
```

Full grow-lab path documented in [THE_RECIPE.md](THE_RECIPE.md).

## Integrity

We do not claim benchmarks we did not run. Independent evaluators: please report issues; weights are provided **as-is** for research.