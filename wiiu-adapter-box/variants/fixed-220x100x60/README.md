# Example variant — fixed universal stack, 220 × 100 × 60 mm cavity

Rendered from `wiiu-adapter-box/lib.scad` with:

```
stack_mode = "fixed"
cav_l = 220
cav_w = 100
cav_h = 60
```

- Outer box: **225 × 105 × 62.5 mm** (rails protrude 3 mm below base → print height 65.5 mm)
- Lid plate: **230 × 110 mm**, thickness 6 mm + 5 mm lip
- Stacking: universal fixed rails at y = −30/0/+30, outer rails 178 mm, center rail 105 mm,
  lid grooves 178.4 mm — same pattern as the standard 180 × 75 box, so this variant
  can share lids / cross-stack (smaller box on larger lid is the stable direction).
- Bed: box 225 × 105 + lid 230 × 110 fit together on the 250 × 250 mm bed
  (place side by side along Y: 105 + 110 = 215 mm, max length 230 mm ≤ 250 mm).

## Files

| File | Description |
|---|---|
| `box.stl` | Body, open side up |
| `lid.stl` | Lid, already flipped (lip up, grooves down) |
| `box_iso.png`, `lid_iso.png`, `model_iso.png`, `stack_iso.png` | Previews |

## Regenerate

```bash
cd wiiu-adapter-box
P=(-D 'stack_mode="fixed"' -D cav_l=220 -D cav_w=100 -D cav_h=60)
openscad --backend=manifold "${P[@]}" -o variants/fixed-220x100x60/box.stl box.scad
openscad --backend=manifold "${P[@]}" -o variants/fixed-220x100x60/lid.stl lid.scad
```
