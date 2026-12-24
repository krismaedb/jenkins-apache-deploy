#!/usr/bin/env bash
# Copies the site from the Jenkins workspace to the Apache web root.
set -euo pipefail

SRC="${WORKSPACE:-$(pwd)}/site"
DEST="${WEB_ROOT:-/var/www/html}"

[ -f "$SRC/index.html" ] || { echo "ERROR: $SRC/index.html not found"; exit 1; }
[ -w "$DEST" ] || { echo "ERROR: no write access to $DEST"; exit 1; }

echo "Build ${BUILD_NUMBER:-local}: deploying $SRC to $DEST"
cp -r "$SRC/." "$DEST/"
cmp -s "$SRC/index.html" "$DEST/index.html" || { echo "ERROR: verification failed"; exit 1; }
echo "Deployment successful"
