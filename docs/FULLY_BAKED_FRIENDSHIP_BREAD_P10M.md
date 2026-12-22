# Fully Baked Friendship Bread (P-10M)

![Fully Baked Friendship Bread — three days before Christmas 2026](assets/fully-baked-christmas-2026-banner.png)

Read the day-of story: [STORY_THREE_DAYS_BEFORE_CHRISTMAS.md](STORY_THREE_DAYS_BEFORE_CHRISTMAS.md)

**Display name:** Fully Baked Friendship Bread  
**Ship step:** `STEP-120450` (Dec 2026)  
**Academy lane:** `fully_baked_all_downloads_seagate_live`  
**Format:** `User:` / `BREAD:` · Raw decode in [CP Academy](http://127.0.0.1:8766/academy)

## Training corpus

Merged Seagate jsonl `breadcrumbs_v016_all_downloads_train.jsonl`:

- Friendship Bread Breadcrumbs v016 base
- **My notes** (Downloads)
- **GROUNDMINDS_Novelty_CHERO_Identity_v1**
- **GROUNDMINDS_Unification_Training_001**
- Prior all-downloads / LM / universe slices (deduped)

Pinned EXP-LEAN structural weights remain at `STEP-120250` on Seagate; this lineup entry is the **chat** weights for personal notes + Downloads.

## Weights bundle (dev tree)

```
CognitivePhysics-slm-v1/joel-lm/exports/FRIENDSHIP-BREAD-BREADCRUMBS-GITHUB/fully-baked-friendship-bread-p10m/
```

| File | Role |
|------|------|
| `model.pt` | Native PyTorch checkpoint (~10M params) |
| `vocab.json` | Tokenizer |
| `MODEL_CARD.md` | Lineage |
| `training_config.json` | Academy lane + deploy path |

## GitHub release (same flow as 3M / 30M / 100M)

1. `./joel friendship-bread release-prep` in **CognitivePhysics-slm-v1**
2. Upload `fully-baked-friendship-bread-p10m/model.pt` as a **Release asset** on [cognitive-physics-friendship-bread](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread) (tag e.g. `fully-baked-p10m-step-120450`)
3. Commit metadata only in the public repo (this doc + `STARTER_MANIFEST.json`); do not commit `.pt` unless you use LFS by choice

## Talk in app

```bash
EXP_LEAN_SHIP_STEP=120450 bash ~/Developer/CognitivePhysics-slm-v1/scripts/bread-p10m-exp-lean-add-to-app.sh
```