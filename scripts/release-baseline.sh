#!/usr/bin/env bash
set -euo pipefail

# airx 1.34.0 was published from arxlang/arx. Anchor its version on this
# repository's initial commit so the first independent release advances it.
if ! git rev-parse --verify --quiet refs/tags/1.34.0 >/dev/null; then
  git tag 1.34.0 2c8440163096777cfdae525ebbeca27160e784a4
fi
