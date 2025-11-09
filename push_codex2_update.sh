#!/usr/bin/env bash
# ===============================================================
# Codex 2.0 Git Push Script
# ===============================================================

git add codex_original VIC_3_CODEX_2.0_V_0 VIC_3_CODEX_2.0_V_1 CODEX_2.0_PROJECT_GUIDE.txt GPT_FIX_LOG.txt

git commit -m "Codex 2.0: add/update all phases and logs"
git push
git tag codex2.0_v1
git push --tags

echo "✅ Codex 2.0 successfully pushed to GitHub!"
