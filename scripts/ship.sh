#!/data/data/com.termux/files/usr/bin/bash
# Commit, push, wait for the GitHub Actions build, and save the APK to Downloads.
# Usage:
#   bash scripts/ship.sh "commit message"          build from main
#   bash scripts/ship.sh "commit message" v1.2.0   also tag a release
set -euo pipefail

MSG="${1:-update}"
TAG="${2:-}"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"

git add -A
git commit -m "$MSG" || echo "Nothing new to commit, pushing anyway."
git push origin "$BRANCH"

REF="$BRANCH"
if [ -n "$TAG" ]; then
  git tag "$TAG"
  git push origin "$TAG"
  REF="$TAG"
fi

HEAD_SHA="$(git rev-parse HEAD)"
echo "Waiting for the build to start..."
RUN_ID=""
for _ in $(seq 1 30); do
  RUN_ID="$(gh run list --commit "$HEAD_SHA" --workflow build.yml --limit 5 \
    --json databaseId,headBranch -q "map(select(.headBranch==\"$REF\"))[0].databaseId" 2>/dev/null || true)"
  [ -n "$RUN_ID" ] && [ "$RUN_ID" != "null" ] && break
  sleep 4
done
if [ -z "$RUN_ID" ] || [ "$RUN_ID" = "null" ]; then
  echo "Could not find the build. Check the Actions tab on GitHub." >&2
  exit 1
fi

gh run watch "$RUN_ID" --exit-status

DEST="$HOME/storage/downloads/ship-from-phone/run-$RUN_ID"
[ -d "$HOME/storage/downloads" ] || DEST="$HOME/ship-from-phone/run-$RUN_ID"
mkdir -p "$DEST"
gh run download "$RUN_ID" -n apk -D "$DEST"
echo "APK saved in: $DEST"
ls -1 "$DEST"
