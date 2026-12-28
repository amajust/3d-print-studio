# 3D Print Studio — Parametric FDM Models

Parametric OpenSCAD models designed for support-free FDM printing, sliced for
**Anycubic Kobra S1 (0.4 mm hardened steel nozzle) + ACE Pro** with
**AnycubicSlicerNext**.

## Repository layout

**One top-level folder per model.** Each model folder is self-contained: OpenSCAD
source, print-ready STL, preview images, and (if sliced) its `slice/` profiles
and `.3mf` project.

```
wiiu-adapter-box/    Stackable enclosure for the Nintendo Wii U AC adapter
toothbrush-holder/   Wall-mounted toothbrush + toothpaste holder
test_bracket/        Small test bracket for the render → slice workflow
scripts/             Shared render helper (render_3d.sh)
```

### Adding a new model

1. Create a new folder at the repo root named after the model, e.g. `cable-clip/`.
2. Add `model.scad` (put shared geometry/parameters in the same folder, e.g.
   `lib.scad`) and render it:
   ```bash
   ./scripts/render_3d.sh cable-clip/model.scad
   ```
   This produces `cable-clip/model.stl` + `model_iso.png`, `model_top.png`,
   `model_front.png`.
3. If you slice it, keep the profiles/project in `cable-clip/slice/`
   (G-code is git-ignored).
4. Add a row for it in the table below and a short `cable-clip/README.md`.

## Models

Published on Printables: [Stackable Wii U Adapter Box (WUP-002) — parametric, no supports](https://www.printables.com/model/1983003-stackable-wii-u-adapter-box-wup-002-parametric-no)

| Folder | Description | Recommended print |
|---|---|---|
| [`wiiu-adapter-box/`](wiiu-adapter-box) | Stackable enclosure for the Nintendo Wii U AC adapter (WUP-002, brick ~170×66×40 mm). Round Ø26 cable exit in the end wall + connecting 40×16 mm floor slot so the fixed Type-C plug (35.3×13.7 mm, pins down) slides straight out. Three trapezoidal stacking rails on the base + matching grooves in the lid. No logo/label. | **PETG (clear/translucent)**, no supports. See [`wiiu-adapter-box/slice/final-v13-clear/`](wiiu-adapter-box/slice/final-v13-clear) — box + lid on one plate, 203 layers, ~206.9 g, ~9h21m |
| [`toothbrush-holder/`](toothbrush-holder) | Wall-mounted toothbrush + toothpaste holder, adhesive mount (no screws): 3 brush slots with drains + half-pipe toothpaste cradle. | **PETG**, no supports, 0.28 mm, 3 walls, 20% gyroid, 248 °C. ~125 g, ~4h17m |
| [`test_bracket/`](test_bracket) | Small test bracket used to validate the render → slice workflow. | PLA/PETG test print |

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
./scripts/render_3d.sh <model-folder>/model.scad
```

Uses `openscad --backend=manifold --render` to export `model.stl` plus
multi-angle preview PNGs next to the `.scad` file.

## License

- OpenSCAD source code, scripts, and slicer profiles: **MIT** (see `LICENSE.md`)
- 3D model files (STL / 3MF / preview images): **CC BY-NC-SA 4.0**
