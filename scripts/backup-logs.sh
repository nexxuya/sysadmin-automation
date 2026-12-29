#!/bin/bash
set -euo pipefail

SRC_DIR="$HOME/practice/logs"
DEST_DIR="$HOME/practice/backup"
STAMP="$(date +%F_%H-%M)"
ARCHIVE="$DEST_DIR/logs-$STAMP.tar.gz"

if [ ! -d "$SRC_DIR" ]; then
  echo "Немає папки $SRC_DEST" >&2
  exit 1
fi

mkdir -p "DEST_DIR"

tar -czf "$ARCHIVE" -C "$SRC_DIR" .

echo "Готово: $ARCHIVE"
ls -lh "$ARCHIVE"
