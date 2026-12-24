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

1. Open [Releases](https://github.com/Cognitivephysics/cognitive-physics-friendship-bread/releases) and select tag **`fully-baked-p10m-step-120450`**.
2. **For chat:** download `model.safetensors`, `config.json`, and `tokenizer.json` into one folder (e.g. `weights/`).
3. **For native resume / fine-tune:** download `model.pt` and `vocab.json`.
4. **All-in-one:** `FULLY-BAKED-P10M-NATIVE-20261222.tar.gz` on that release.
5. Verify SHA256 against [`STARTER_MANIFEST.json`](../STARTER_MANIFEST.json) → `breadcrumbs.fully_baked_p10m.sha256_release_files`.

See [RELEASE_ASSETS.md](../RELEASE_ASSETS.md) for the full asset list per tag.

## Chat locally

From the repo root (after clone + download):

```bash
pip install -r quickstart/requirements.txt
python quickstart/bread_chat.py --weights-dir weights
```

Step-by-step: [QUICKSTART.md](QUICKSTART.md). Bundle layout: [MODEL_CARD_FULLY_BAKED_P10M.md](MODEL_CARD_FULLY_BAKED_P10M.md).