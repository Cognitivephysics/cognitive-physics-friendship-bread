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

### Step A — Create the empty repo on GitHub (required first)

`Repository not found` means **Step A was skipped**. Git cannot push until the repo exists.

1. Sign in at https://github.com  
2. Open **https://github.com/organizations/Cognitivephysics/repositories/new**  
3. Name: **`cognitive-physics-friendship-bread`** (exact, lowercase, hyphens)  
4. **Public** · **Do not** add README / license / gitignore on GitHub (you already committed those)  
5. Click **Create repository**

### Step B — Push your existing commit

You already have commit `b423c0c` locally. Only push:

```bash
cd ~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/cognitive-physics-friendship-bread-github-staging

# if you already ran `git remote add` once and it failed, fix URL:
git remote remove origin 2>/dev/null
git remote add origin https://github.com/Cognitivephysics/cognitive-physics-friendship-bread.git

git push -u origin main
```

**HTTPS auth:** use a [Personal Access Token](https://github.com/settings/tokens) as the password, or:

```bash
gh auth login
gh repo create Cognitivephysics/cognitive-physics-friendship-bread --public --source=. --remote=origin --push
```

(Only use `gh repo create` if the repo does **not** already exist on GitHub.)

Attach **Release** `thanksgiving-2026-100m` assets (do not commit to git):

- Upload folder contents from  
  `~/Developer/CognitivePhysics-slm-v1/joel-lm/exports/GROUNDMINDS-Friendship-Bread/Breadcrumb-100M/`  
  **or** the tarball  
  `FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz`