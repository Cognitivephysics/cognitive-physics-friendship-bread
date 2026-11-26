#!/usr/bin/env bash
set -euo pipefail

# ~/.config is root-owned on some Macs; persist gh session here instead.
export GH_CONFIG_DIR="${GH_CONFIG_DIR:-$HOME/Library/Application Support/gh}"
mkdir -p "$GH_CONFIG_DIR"

REPO="Cognitivephysics/cognitive-physics-friendship-bread"
TAG="thanksgiving-2026-100m"
TITLE="Cognitive Physics Friendship Bread 100M — Starter Batch"
EXPORT_DIR="${HOME}/Developer/CognitivePhysics-slm-v1/joel-lm/exports/GROUNDMINDS-Friendship-Bread/Breadcrumb-100M"
TARBALL="${HOME}/Developer/CognitivePhysics-slm-v1/joel-lm/exports/FRIENDSHIP-BREAD-100M-PUBLIC-20261126.tar.gz"
STAGING="${HOME}/Developer/CognitivePhysics-slm-v1/joel-lm/exports/cognitive-physics-friendship-bread-github-staging"
NOTES="${STAGING}/RELEASE_NOTES_thanksgiving-2026-100m.md"

if ! gh auth status -h github.com &>/dev/null; then
  echo "Run: gh auth login -h github.com"
  exit 1
fi

if gh release view "$TAG" --repo "$REPO" &>/dev/null; then
  echo "Release $TAG already exists; uploading assets only."
  gh release upload "$TAG" --repo "$REPO" --clobber \
    "${EXPORT_DIR}/model.safetensors" \
    "${EXPORT_DIR}/model-F16.gguf" \
    "${EXPORT_DIR}/model-Q8_0.gguf" \
    "${EXPORT_DIR}/model-Q4_K_M.gguf" \
    "${EXPORT_DIR}/config.json" \
    "${EXPORT_DIR}/tokenizer.json" \
    "${EXPORT_DIR}/README.md" \
    "${EXPORT_DIR}/BREADCRUMB_MANIFEST.json" \
    "${EXPORT_DIR}/LICENSE" \
    "$TARBALL"
else
  gh release create "$TAG" --repo "$REPO" --title "$TITLE" --notes-file "$NOTES" \
    "${EXPORT_DIR}/model.safetensors" \
    "${EXPORT_DIR}/model-F16.gguf" \
    "${EXPORT_DIR}/model-Q8_0.gguf" \
    "${EXPORT_DIR}/model-Q4_K_M.gguf" \
    "${EXPORT_DIR}/config.json" \
    "${EXPORT_DIR}/tokenizer.json" \
    "${EXPORT_DIR}/README.md" \
    "${EXPORT_DIR}/BREADCRUMB_MANIFEST.json" \
    "${EXPORT_DIR}/LICENSE" \
    "$TARBALL"
fi

echo "Done: https://github.com/${REPO}/releases/tag/${TAG}"