#!/bin/bash
cd "$(dirname "$0")"

REPO="https://github.com/TheCUbicMind/obby-game.git"

echo "Pushing Obby game to GitHub (TheCUbicMind/obby-game)..."
echo ""
echo "If this is your first push:"
echo "  1. Create an empty repo at https://github.com/new named 'obby-game'"
echo "  2. When asked for a password, use a GitHub Personal Access Token (not your account password)"
echo ""

if ! git remote get-url origin &>/dev/null; then
  git remote add origin "$REPO"
fi

git push -u origin main

if [ $? -eq 0 ]; then
  echo ""
  echo "Done! Next: deploy relay at https://dashboard.render.com/select-repo?type=blueprint"
else
  echo ""
  echo "Push failed — create the repo on GitHub first, then run this again."
fi
echo ""
read -p "Press Enter to close…"
