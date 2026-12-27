#!/bin/zsh
set -e
export PATH="/Users/deck/.local/bin:$PATH"

if [ -z "$1" ]; then
  echo "Usage: $0 <path/to/model.scad>"
  exit 1
fi

SCAD="$1"
DIR="$(dirname "$SCAD")"
BASE="$(basename "$SCAD" .scad)"
STL="$DIR/${BASE}.stl"
ISO="$DIR/${BASE}_iso.png"
TOP="$DIR/${BASE}_top.png"
FRONT="$DIR/${BASE}_front.png"

echo "Rendering STL: $STL"
openscad --backend=manifold -o "$STL" "$SCAD"

echo "Rendering ISO preview: $ISO"
openscad --backend=manifold --render --imgsize=1024,768 --autocenter --viewall \
  --colorscheme="Tomorrow Night" \
  --camera=0,0,0,55,0,40,0 \
  -o "$ISO" "$SCAD"

echo "Rendering TOP preview: $TOP"
openscad --backend=manifold --render --imgsize=800,600 --autocenter --viewall \
  --colorscheme="Tomorrow Night" \
  --camera=0,0,0,0,0,0,0 \
  -o "$TOP" "$SCAD"

echo "Rendering FRONT preview: $FRONT"
openscad --backend=manifold --render --imgsize=800,600 --autocenter --viewall \
  --colorscheme="Tomorrow Night" \
  --camera=0,0,0,90,0,0,0 \
  -o "$FRONT" "$SCAD"

ls -lh "$STL" "$ISO" "$TOP" "$FRONT"
