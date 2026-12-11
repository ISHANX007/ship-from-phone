#!/data/data/com.termux/files/usr/bin/bash
# One-time setup in Termux: git, GitHub CLI, Java (for keytool) and storage access.
set -euo pipefail

pkg update -y
pkg install -y git gh openjdk-17 coreutils
termux-setup-storage || true   # lets ship.sh save APKs to your Downloads folder

if ! gh auth status >/dev/null 2>&1; then
  echo "Sign in to GitHub (choose HTTPS and 'Login with a web browser'):"
  gh auth login
fi
gh auth setup-git

if [ -z "$(git config --global user.name || true)" ]; then
  read -rp "Your name for commits: " NAME
  read -rp "Your GitHub email (or noreply address): " EMAIL
  git config --global user.name "$NAME"
  git config --global user.email "$EMAIL"
fi

echo "Done. Next: bash scripts/ship.sh \"first build\""
