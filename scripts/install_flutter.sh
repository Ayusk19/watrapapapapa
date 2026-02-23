#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="3.29.0"
INSTALL_DIR="${1:-$HOME/.local/flutter}"
ARCHIVE="flutter_linux_${FLUTTER_VERSION}-stable.tar.xz"
URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/${ARCHIVE}"

mkdir -p "$(dirname "$INSTALL_DIR")"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fL "$URL" -o "$TMP_DIR/$ARCHIVE"
rm -rf "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
tar -xf "$TMP_DIR/$ARCHIVE" -C "$INSTALL_DIR" --strip-components=1

"$INSTALL_DIR/bin/flutter" --version

echo ""
echo "Flutter installed at: $INSTALL_DIR"
echo "Add to PATH: export PATH=\"$INSTALL_DIR/bin:\$PATH\""
