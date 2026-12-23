#!/usr/bin/env bash
# Refresh agents/grok/docs from the public Grok Build repository (Apache-2.0).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
URL="https://github.com/xai-org/grok-build"
SRC="crates/codegen/xai-grok-pager/docs/user-guide"
DEST="$ROOT/agents/grok/docs"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git clone -q --depth 1 --filter=blob:none --no-checkout "$URL" "$TMP/up"
git -C "$TMP/up" checkout -q HEAD -- LICENSE "$SRC"
[ -f "$TMP/up/$SRC/README.md" ] || { echo "Guide not found upstream at $SRC" >&2; exit 1; }

COMMIT="$(git -C "$TMP/up" log -1 --format='%H')"
DATE="$(git -C "$TMP/up" log -1 --format='%cs')"
rm -rf "$DEST/user-guide"
cp -R "$TMP/up/$SRC" "$DEST/user-guide"
cp "$TMP/up/LICENSE" "$DEST/LICENSE"
sed "s|^- Commit: .*|- Commit: \`$COMMIT\` ($DATE)|" "$DEST/UPSTREAM.md" > "$TMP/UPSTREAM.md"
cp "$TMP/UPSTREAM.md" "$DEST/UPSTREAM.md"
echo "Grok docs now at $COMMIT ($DATE). Review with: git diff --stat agents/grok/docs"
