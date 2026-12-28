# Wii U Adapter Box — stackable enclosure (v13)

**Published on Printables:** [Stackable Wii U Adapter Box (WUP-002) — parametric, no supports](https://www.printables.com/model/1983003-stackable-wii-u-adapter-box-wup-002-parametric-no)

Stackable storage box for the **Nintendo Wii U AC adapter (WUP-002)**, sized to
keep the fixed cable plugged in. Prints without supports; stackable via three
rails on the base and matching grooves in the lid.

![ISO preview](model_iso.png)

## Files

| File | Description |
|---|---|
| `box.stl` / `lid.stl` | **Print these.** Body (open side up) + lid (already flipped, lip up) |
| `model.stl` | Assembled preview (box + lid) |
| `stack.stl` | Two boxes stacked (demo) |
| `lib.scad` | Parametric geometry (dimensions, cable exit, rails, lid groove) |
| `box.scad`, `lid.scad`, `model.scad`, `stack.scad`, `cutaway.scad` | OpenSCAD entry points |
| `parametric.scad` | Self-contained OpenSCAD Customizer file for browser (openscad.app / Printables / MakerWorld) |
| `variants/fixed-220x100x60/` | Example resized variant: cavity 220×100×60, `stack_mode="fixed"` (universal rails), STL + previews + notes |
| `slice/final-v13-clear/` | **Recommended:** clear PETG slice project (`wiiu-box-v13-clear-petg_project.3mf`) + previews |
| `slice/final-v13/` | Standard PETG slice project |
| `slice/process-transparent.json`, `slice/filament-transparent.json` | Transparent PETG recipe profiles |

## Key dimensions

- Cavity **180 × 75 × 50 mm** (fits brick ~170 × 66 × 40 mm), wall 2.5 mm
- Outer box **185 × 80 × 55.5 mm**; lid plate **190 × 85 × 6 mm** (+5 mm lip)
- Cable exit: **Ø26 mm** round hole in the end wall, tangent to the floor, joined
  to a **40 × 16 mm floor slot** (40 mm along box length = plug length 35.3 mm;
  16 mm across = plug thickness 13.7 mm). The fixed Type-C plug stands upright,
  pins down, and drops out through the slot without removing the cable.
- Stacking: 3 trapezoidal rails (wide 18 mm, length 178 mm, center rail 105 mm
  to clear the cable slot) + 3 grooves in the lid (18.4 mm wide, 0.4 mm/side
  clearance, 3.6 mm deep).
- Lid lip friction-fit clearance 0.25 mm/side; PETG snap-fit reference 0.22 mm.
- No logo/label on the box.

## Browser parametric (no install)

Open the self-contained parametrik model directly from this public GitHub repo in
OpenSCAD WASM in the browser:

**https://openscad.app/#/gh/amajust/3d-print-studio/wiiu-adapter-box/parametric.scad**

Sliders/dropdowns: `cav_l`, `cav_w`, `cav_h`, `stack_mode` (`adaptive`/`fixed`),
and `part` (`box` / `lid` / `model` / `stack`). Export STL straight from the browser.
Example with values pre-filled:
`https://openscad.app/#/gh/amajust/3d-print-studio/wiiu-adapter-box/parametric.scad?cav_l=220&cav_w=100&cav_h=60&stack_mode=fixed&part=box`

`parametric.scad` is self-contained, so the same file can also be uploaded to the
Printables / MakerWorld Parametric Model Maker or Thingiverse Customizer to enable
their native browser "Customize" button.

## Parametric resize

All dimensions are derived in `lib.scad` from three primary cavity values:

```scad
cav_l = 180;   // panjang dalam (X)
cav_w = 75;    // lebar dalam (Y)
cav_h = 50;    // tinggi dalam (Z)
```

Changing them automatically updates the outer shell, lid plate + lip, lid grooves,
rail length/positions (3 rails), vents, floor cable slots, and stacked height.

**Two stacking modes** (`stack_mode` in `lib.scad`):

| Mode | Rail/groove layout | Cross-size stacking | Requirements |
|---|---|---|---|
| `"adaptive"` (default) | Derived from `cav_l`/`cav_w`: outer rails stay 1 mm from the outer wall, rails lengthen with the box | Only identical variants guaranteed | `cav_l >= 120`, `cav_w >= 68` |
| `"fixed"` | Universal constant layout: rail y = −30/0/+30, outer rail 178 mm, center rail 105 mm, lid groove 178.4 mm, lid vent 100 mm at y=±15 | Yes — any fixed-mode box can sit on any fixed-mode lid if the footprint fits (smaller box on larger lid is ideal; larger box overhangs) | `cav_l >= 180`, `cav_w >= 75` |

Edit the values at the top of `lib.scad`, or override them from the command line:

```bash
# contoh: diperpanjang 40 mm (adaptive)
openscad --backend=manifold -D cav_l=220 -o box.stl box.scad
openscad --backend=manifold -D cav_l=220 -o lid.stl lid.scad

# contoh: diperlebar 25 mm + lebih tinggi 10 mm (adaptive)
openscad --backend=manifold -D cav_w=100 -D cav_h=60 -o box.stl box.scad
openscad --backend=manifold -D cav_w=100 -D cav_h=60 -o lid.stl lid.scad

# contoh: varian besar dengan rail universal (bisa stack dengan varian fixed lain)
openscad --backend=manifold -D 'stack_mode="fixed"' -D cav_l=220 -D cav_w=100 -o box.stl box.scad
openscad --backend=manifold -D 'stack_mode="fixed"' -D cav_l=220 -D cav_w=100 -o lid.stl lid.scad
```

Notes:
- Valid range (adaptive): `cav_l >= 120`, `cav_w >= 68`, `cav_h >= 40` (checked by `assert`);
  fixed mode needs `cav_l >= 180`, `cav_w >= 75` so the universal rails stay inside the box.
- `fixed` only freezes the stacking pattern; shell, lid plate, lip, side vents and
  cable exit still follow `cav_l`/`cav_w`/`cav_h`.
- Default render (`stack_mode="adaptive"`, 180×75×50) is byte-identical to the
  original shipped `box.stl` / `lid.stl`.
- Bed limit: footprint grows with cavity; lid plate = `(cav_l + 4*wall) × (cav_w + 4*wall)`
  (default 190 × 85 mm). Keep both parts within the 250 × 250 mm bed.
- After resizing, re-slice for the new footprint (weight/time changes with size).

## Print settings (Anycubic Kobra S1 0.4 + ACE Pro)

**Recommended — clear / translucent PETG** (`slice/final-v13-clear/`):

- Filament: **Anycubic PETG Translucent**
- Layer 0.28 mm, 3 walls, **100% rectilinear** infill, no supports, auto brim
- Nozzle 248 °C (first 250 °C), bed 75 °C Textured PEI
- Outer wall 30 mm/s, inner wall 60 mm/s, ironing topmost, seam back, fan max 60%
- Box + lid on one plate (footprint ~166.6 × 189.6 mm)
- Result: 203 layers, **206.86 g** / 162.88 cm³, **~9h 21m** (sport ~7h 26m)
- **Dry the spool first:** ACE Pro 55 °C, 8 h (clear PETG traps moisture → haze/bubbles)

Standard PETG works too (`slice/final-v13/`, same recipe, 100% rectilinear).
`lid.stl` is already oriented lip-up for support-free printing.

## Notes

- The cable is permanently attached to the brick: slide the plug down through
  the floor slot and into the round wall hole; the brick then sits flat inside.
- When boxes are stacked, an upper box's cable exits onto the lid of the lower
  box (accepted trade-off).
- PETG shrinkage ~0.5%: slot ≈ 39.8 × 15.9 mm — still clears the plug.
