# Breadcrumb lineage

![Breadcrumb 3M · 30M · 100M — Thanksgiving releases](assets/thanksgiving-social-card.png)

Independent **from-scratch** ladders share dialogue format and corpus hygiene; each size has its own M0/M1/SFT run tree.

```
Literature (Cognitive Physics canon)
        ↓
   JSONL dialogue (User:/BREAD:)
        ↓
   v2_clean freeze (CP_CORPUS_V2_CLEAN)
        ↓
┌───────────────────────────────────────────────────────┐
│ Breadcrumb-3M (P-3.0M)                                  │
│  M1: joel-lm/models/M1_BOOK                           │
│  Deploy: models-FRIENDSHIP-BREAD/BREAD_FULL ✓ (v2)   │
├───────────────────────────────────────────────────────┤
│ Breadcrumb-30M (P-30M)                                │
│  M1: joel-lm/models-P30M/M1_BOOK                      │
│  Deploy: models-FRIENDSHIP-BREAD-P30M/BREAD_FULL *    │
├───────────────────────────────────────────────────────┤
│ Breadcrumb-100M (P-100M)                              │
│  M1: joel-lm/models-P100M/M1_BOOK                    │
│  Deploy: models-FRIENDSHIP-BREAD-P100M/BREAD_FULL ✓  │
│  Chat default: ./joel bread                           │
└───────────────────────────────────────────────────────┘
* in training / not yet on GitHub Release
```

## Architecture constant

All sizes use **`CognitivePhysicsLM`** with profile-specific width/depth (see each `config.json`).

## Not derived from each other

30M and 100M are **separate width ladders**, not distillations of the parent size. They share **corpus philosophy** and cleaning rules, not weight tensors.

## Friendship vs Joel-SLM

**Friendship Bread** uses `User:` / `BREAD:` and this public repo. **Joel-SLM** grow-lab models use `Joel:` / `Joel-SLM:`—separate product line, same research codebase locally.