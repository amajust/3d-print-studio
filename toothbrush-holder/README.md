# Toothbrush Holder — wall-mounted, no screws

Adhesive-mount holder for 3 toothbrushes + toothpaste tube. Prints flat with the
back plate on the bed (back face = adhesive surface), self-supporting, no screws.

![ISO preview](model_iso.png)

## Files

| File | Description |
|---|---|
| `model.stl` | **Print this** (back plate on bed, z=0) |
| `model.scad` | Parametric OpenSCAD source |
| `slice/toothbrush-holder.3mf` | Sliced project (PETG) |
| `slice/process-holder.json`, `slice/filament-petg.json` | Slicer presets |
| `slice/slice_top.png`, `slice/slice_side.png` | Toolpath previews |

## Key dimensions

- Back plate **170 × 110 × 4 mm** (rounded r6), adhesive surface on the back
- 3 toothbrush slots, **14 mm** wide (handle + clearance), 21.5 mm pitch,
  with Ø5 mm drain holes
- Toothpaste cradle: half-pipe Ø32 mm tube clearance, 80 mm long, 2 drain slots
- Print orientation: back flat on bed; mounted +Y = up, +Z = out from wall

## Print settings

- **PETG**, nozzle 248 °C / first layer 250 °C, bed 75 °C Textured PEI
- Layer 0.28 mm, 3 walls, 20% gyroid infill, no supports, no ironing
- Result: ~125.4 g, 157 layers, ~4h 17m
- Mount with 3M VHB / nano tape on the flat back plate
