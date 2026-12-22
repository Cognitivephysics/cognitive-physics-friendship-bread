# Fully Baked Friendship Bread (P-10M)

![Fully Baked Friendship Bread — three days before Christmas 2026](assets/fully-baked-christmas-2026-banner.png)

Read the day-of story: [STORY_THREE_DAYS_BEFORE_CHRISTMAS.md](STORY_THREE_DAYS_BEFORE_CHRISTMAS.md)

**Display name:** Fully Baked Friendship Bread  
**Release tag:** `fully-baked-p10m-step-120450` (Dec 2026)  
**Format:** `User:` / `BREAD:` (see [QUICKSTART.md](QUICKSTART.md))

## Training (public lineage)

Same public recipe as the Thanksgiving Breadcrumbs:

- **Breadcrumbs v016** SFT stack on scrubbed Cognitive Physics dialogue
- Frozen manifest: `CP_CORPUS_V2_CLEAN` (`version: 20261126`) — see [TRAINING_REPORT.md](TRAINING_REPORT.md) and `FRIENDSHIP_BREAD_BREADCRUMBS.json` → `corpus_v2`

Training corpus JSONL is **not** shipped in this repository; weights are on **GitHub Releases** only.

## Download weights

1. Open [Releases](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases) and select tag **`fully-baked-p10m-step-120450`** (when published).
2. Download `model.pt` (and bundled tokenizer files if provided on that release).
3. See [RELEASE_ASSETS.md](../RELEASE_ASSETS.md) for the Thanksgiving tags; Fully Baked follows the same pattern.

## Chat locally

```bash
cd quickstart
pip install -r requirements.txt
python bread_chat.py --ckpt-dir /path/to/downloaded/fully-baked-friendship-bread-p10m
```

See [MODEL_CARD_FULLY_BAKED_P10M.md](MODEL_CARD_FULLY_BAKED_P10M.md) for bundle layout.