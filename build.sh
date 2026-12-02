#!/usr/bin/env sh
set -eu

INPUT="${1:-map.jpg}"
OUT_DIR="tiles"
TILE_SIZE="${TILE_SIZE:-256}"
QUALITY="${QUALITY:-85}"

if ! command -v vips >/dev/null 2>&1; then
  echo "Ошибка: libvips не найден. Установи libvips-tools (Ubuntu) или vips (Homebrew)." >&2
  exit 1
fi

if [ ! -f "$INPUT" ]; then
  echo "Ошибка: не найден исходник: $INPUT" >&2
  echo "Положи картинку в корень проекта под именем map.jpg или передай путь: ./build.sh путь/к/картинке.png" >&2
  exit 1
fi

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

vips dzsave "$INPUT" "$OUT_DIR/map" \
  --layout dz \
  --tile-size "$TILE_SIZE" \
  --overlap 1 \
  --suffix ".jpg[Q=$QUALITY]"

echo "Готово: $OUT_DIR/map.dzi и тайлы в $OUT_DIR/map_files/"
