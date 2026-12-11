#!/usr/bin/env bash
# Build the Claude Desktop bundle (mcpie.mcpb) and, with --upload, attach it to the
# GitHub release for the current version.
#   scripts/build-mcpb.sh            validate manifest + pack mcpie.mcpb
#   scripts/build-mcpb.sh --upload   ...and upload it to release v<version> (replaces an existing asset)
set -euo pipefail
cd "$(dirname "$0")/.."
VER=$(python3 -c 'import json;print(json.load(open("manifest.json"))["version"])')
PYVER=$(sed -n 's/^version = "\(.*\)"/\1/p' pyproject.toml)
[ "$VER" = "$PYVER" ] || { echo "manifest.json version $VER != pyproject.toml $PYVER"; exit 1; }
npx --yes @anthropic-ai/mcpb validate manifest.json
npx --yes @anthropic-ai/mcpb pack . mcpie.mcpb
ls -la mcpie.mcpb
if [ "${1:-}" = "--upload" ]; then
  gh release upload "v$VER" mcpie.mcpb --clobber --repo SuperAngryMonkey/mcpie
  echo "uploaded mcpie.mcpb to v$VER"
fi
