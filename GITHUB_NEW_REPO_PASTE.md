# GitHub → create under **Cognitivephysics**

**Org:** https://github.com/Cognitivephysics

**New repo (when signed in):**  
https://github.com/organizations/Cognitivephysics/repositories/new  

Or: https://github.com/new → Owner: **Cognitivephysics**

| Field | Value |
|--------|--------|
| **Owner** | **`Cognitivephysics`** (org) — https://github.com/Cognitivephysics |
| **Repository name** | `cognitive-physics-friendship-bread` |
| **Description** | Thanksgiving 2026 starter batch — Cognitive Physics Friendship Bread SLMs (3M / 30M / 100M). Safetensors + GGUF for local research. Not a finished product — weights to grow your own. |
| **Public** | ✅ Public |
| **Add README** | ❌ Off (push the README from this staging folder) |
| **Add .gitignore** | Python (optional; staging includes `.gitignore`) |
| **Add license** | MIT License (recommended) |

After **Create repository**, run from your machine:

```bash
cd ~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/cognitive-physics-friendship-bread-github-staging
git init -b main
git add README.md LICENSE .gitignore RELEASE_ASSETS.md
git commit -m "Cognitive Physics Friendship Bread — starter batch README"
git remote add origin https://github.com/Cognitivephysics/cognitive-physics-friendship-bread.git
git push -u origin main
```

Attach **Release** `thanksgiving-2026-100m` assets (do not commit to git):

- Upload folder contents from  
  `~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/GROUNDMINDS-Friendship-Bread/Breadcrumb-100M/`  
  **or** the tarball  
  `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz`