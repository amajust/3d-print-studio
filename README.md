# 3D Print Studio — Parametric FDM Models

Parametric OpenSCAD models designed for support-free FDM printing, sliced for
**Anycubic Kobra S1 (0.4 mm hardened steel nozzle) + ACE Pro** with
**AnycubicSlicerNext**.

## Models

| Model | Description | Recommended print |
|---|---|---|
| [`models/wiiu-adapter-box`](models/wiiu-adapter-box) | Stackable enclosure for the Nintendo Wii U AC adapter (WUP-002, brick ~170×66×40 mm). Round Ø26 cable exit in the end wall + connecting 40×16 mm floor slot so the fixed Type-C plug (35.3×13.7 mm, pins down) slides straight out. Three trapezoidal stacking rails on the base + matching grooves in the lid. No logo/label. | **PETG (clear/translucent)**, no supports. See [`slice/final-v13-clear/`](models/wiiu-adapter-box/slice/final-v13-clear) — box + lid on one plate, 203 layers, ~206.9 g, ~9h21m |
| [`models/toothbrush-holder`](models/toothbrush-holder) | Wall-mounted toothbrush + toothpaste holder, adhesive mount (no screws): 3 brush slots with drains + half-pipe toothpaste cradle. | **PETG**, no supports, 0.28 mm, 3 walls, 20% gyroid, 248 °C. ~125 g, ~4h17m |
| [`models/test_bracket`](models/test_bracket) | Small test bracket used to validate the render → slice workflow. | PLA/PETG test print |

Source files are `lib.scad` / `*.scad`; print-ready parts are the `*.stl` files
in each model folder (`box.stl`, `lid.stl`, etc.). Slicer projects (`.3mf`,
without G-code) and print profiles (`*.json`) live in each `slice/` folder.

## Print settings — clear / translucent PETG (Kobra S1)

Used for `wiiu-adapter-box/slice/final-v13-clear/wiiu-box-v13-clear-petg_project.3mf`:

- **Filament preset:** Anycubic PETG Translucent @Anycubic Kobra S1 0.4 nozzle
- **Process:** 0.20mm PETG Translucent (Hardened Steel) with overrides:
  - Layer height **0.28 mm**, line width 0.45 mm, **3 walls**
  - **100% rectilinear** infill (solid, keeps the part clear instead of cloudy)
  - Nozzle **248 °C** (first layer 250 °C), bed **75 °C** on Textured PEI
  - Outer wall 30 mm/s, inner wall 60 mm/s, top surface 30 mm/s, ironing **topmost**
  - Seam **back**, fan max 60%, **no supports**, auto brim
- **Dry the filament first:** ACE Pro **55 °C for 8 h** before printing clear PETG
  (water content causes bubbles/haze in transparent parts).
- Bed placement: footprint 166.6 × 189.6 mm on the 250 × 250 mm bed.

## Rendering (OpenSCAD)

```bash
./scripts/render_3d.sh models/<name>/model.scad
```

Uses `openscad --backend=manifold --render` to export `model.stl` plus
multi-angle preview PNGs.

## License

- OpenSCAD source code, scripts, and slicer profiles: **MIT** (see `LICENSE.md`)
- 3D model files (STL / 3MF / preview images): **CC BY-NC-SA 4.0**
