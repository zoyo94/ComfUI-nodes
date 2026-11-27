#!/bin/bash
set -e
echo "===== Fetch all submodules ====="
git submodule foreach git fetch origin

echo -e "\n===== Reset each submodule to remote HEAD branch ====="
git submodule foreach '
echo "--- Submodule: $path ---"
# 获取origin默认分支
DEF_BRANCH=$(git remote show origin | grep "HEAD branch" | awk "{print \$NF}")
echo "Remote default branch: $DEF_BRANCH"
git reset --hard origin/$DEF_BRANCH
'

echo -e "\n✅ All submodules synced to remote default branch (local changes wiped)"

