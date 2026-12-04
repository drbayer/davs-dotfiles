#!/usr/bin/env bash

# Example setup script showing necessary steps for ckp
# Not suitable for distribution

set -euo pipefail

DEST_DIR="${1:-$HOME/bin}"
CKP_URL="https://artifacts.aue1d.internal:443/artifactory/release/ckp/"

LATEST_VERSION=$(curl -s "$CKP_URL" | cut -d '>' -f 2 | cut -d '/' -f 1 | grep -E '^\d' | sort -Vr | head -1)
FILE_URL="https://artifacts.aue1d.internal:443/artifactory/release/ckp/$LATEST_VERSION/ckp-$LATEST_VERSION-darwin_arm64.tar.gz"

TMP_DIR=$(mktemp -d -t ckp)
CUR_DIR=$(pwd)

cd "$TMP_DIR"
curl -s -o "ckp.tar.gz" "$FILE_URL"
tar -xzf ckp.tar.gz
xattr -d com.apple.quarantine ./ckp > /dev/null 2>&1 || echo
mv ./ckp "$DEST_DIR/"
cd "$CUR_DIR"
rm -rf "$TMP_DIR"

