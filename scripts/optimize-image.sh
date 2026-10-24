#!/bin/bash
# Optimiza fotos de discos para la web: las convierte a JPEG, las achica a
# 1200px de ancho y las comprime — el mismo proceso que se usó para cargar
# todo el catálogo actual.
#
# Uso:
#   scripts/optimize-image.sh <foto-o-carpeta-origen> <carpeta-destino>
#
# Ejemplos:
#   scripts/optimize-image.sh ~/Desktop/voodoo.jpeg dangelo-voodoo
#   scripts/optimize-image.sh ~/Desktop/fotos-genesis genesis-nursery-cryme
#   scripts/optimize-image.sh ~/Documents/LarksRecords/pre-order/drop_2/xxxx bauhaus-1979
#
# El segundo argumento es el nombre de carpeta dentro de public/records/
# (así queda /records/<carpeta-destino>/1.jpg, 2.jpg, etc. — esa es la ruta
# que después pegás en el campo "images" del disco, en records.json o en
# Supabase).
#
# Si le pasás una carpeta como origen, procesa todas las fotos que haya
# adentro (jpg, jpeg, png, heic, webp) y las numera en orden.

set -euo pipefail

WIDTH=1200
QUALITY=78
# Miniatura para la grilla del catálogo (se muestra a ~350px, así que 640px alcanza
# hasta para pantallas retina y pesa ~100KB en vez de ~500KB).
THUMB_WIDTH=640
THUMB_QUALITY=68

if [ $# -lt 2 ]; then
  echo "Uso: $0 <foto-o-carpeta-origen> <carpeta-destino>"
  echo "Ejemplo: $0 ~/Desktop/voodoo.jpeg dangelo-voodoo"
  exit 1
fi

SRC="$1"
SLUG="$2"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST_DIR="$REPO_ROOT/public/records/$SLUG"

mkdir -p "$DEST_DIR"

optimize_one() {
  local src="$1"
  local next
  next=$(( $(find "$DEST_DIR" -maxdepth 1 -name "[0-9]*.jpg" 2>/dev/null | wc -l | tr -d ' ') + 1 ))
  local out="$DEST_DIR/$next.jpg"
  sips -s format jpeg -s formatOptions "$QUALITY" --resampleWidth "$WIDTH" "$src" --out "$out" >/dev/null
  sips -s format jpeg -s formatOptions "$THUMB_QUALITY" --resampleWidth "$THUMB_WIDTH" "$src" --out "$DEST_DIR/thumb-$next.jpg" >/dev/null
  echo "✓ $out"
}

if [ -d "$SRC" ]; then
  find "$SRC" -maxdepth 1 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.heic" -o -iname "*.webp" \) | sort | while read -r f; do
    optimize_one "$f"
  done
else
  optimize_one "$SRC"
fi

echo ""
echo "Listo. Fotos guardadas en: public/records/$SLUG/"
echo "Ruta para usar en \"images\": /records/$SLUG/1.jpg (2.jpg, 3.jpg, si hay más)"
