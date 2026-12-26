#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: $0 <repo-slug> <issue-num> <short-slug>"
  echo "Example: $0 hyperframes 142 fix-export-crash"
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SLUG="$1"
ISSUE_NUM="$2"
TASK_SLUG="$3"
REPO_DIR="$ROOT_DIR/workspaces/$SLUG"
BRANCH="fix/${ISSUE_NUM}-${TASK_SLUG}"
WT_DIR="$ROOT_DIR/workspaces/${SLUG}-wt-${ISSUE_NUM}"

[ -d "$REPO_DIR/.git" ] || { echo "Repo not found at $REPO_DIR"; exit 1; }

git -C "$REPO_DIR" fetch --all --prune
DEFAULT_BRANCH=$(git -C "$REPO_DIR" symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@' || echo "main")
BASE_REF="origin/$DEFAULT_BRANCH"
git -C "$REPO_DIR" rev-parse --verify "upstream/$DEFAULT_BRANCH" >/dev/null 2>&1 && BASE_REF="upstream/$DEFAULT_BRANCH"

git -C "$REPO_DIR" worktree add -b "$BRANCH" "$WT_DIR" "$BASE_REF"
echo "Worktree ready: $WT_DIR (branch: $BRANCH from $BASE_REF)"
