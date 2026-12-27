# 3D Print Studio — Workflow & Agents

Workspace ini digunakan bersama **OpenCode** + **Telegram Bot (`3D Print Studio` / `@Nendryabot`)** untuk merancang model 3D siap cetak (3D printer FDM), merender preview gambar, dan menentukan setting slicing terbaik untuk **AnycubicSlicerNext**.

## Tim (3 Agent)
1. **CAD Engineer (`@cad-engineer`)** — Merancang dan menulis file parametrik `<nama-model>/model.scad` (satu folder top-level per model) dengan toleransi cetak FDM (ketebalan dinding, chamfer, clearance baut/snap-fit, minim support).
2. **Render & QA Verifier (`@render-qa`)** — Menjalankan `scripts/render_3d.sh <nama-model>/model.scad` untuk export `.stl` + multi-angle `.png` (`--backend=manifold --render`), memverifikasi `Status: NoError`, dan melampirkan gambar dengan Markdown `![Preview](./<nama-model>/model_iso.png)` serta link `[STL](./<nama-model>/model.stl)` agar bot Telegram otomatis mengirim foto dan file STL.
3. **Slicer & Print Advisor (`@slicer-advisor`)** — Memberikan rekomendasi setting slicing terbaik (material, layer height, wall count, infill, support, brim, orientasi cetak, suhu) dan membantu slicing menggunakan `AnycubicSlicerNext`.

## Permanent Memory
- **MemOS Cloud MCP (`memos-api-mcp`)**: Terhubung ke akun MemOS Cloud (`user_id: amajust`). Gunakan tool `search_memory` untuk mencari konteks/setting print/keputusan lama, dan `add_message` untuk menyimpan preferensi baru, setting filamen/printer yang berhasil, serta keputusan desain penting secara permanen lintas sesi.
- **Lokal fallback**: `/Users/deck/.config/opencode/memory/MEMORY.md` dan `/Users/deck/.config/opencode/memory/USER.md` juga otomatis dimuat melalui `instructions` di `~/.config/opencode/opencode.json`.

## Aturan Render OpenSCAD (macOS)
Selalu gunakan flag:
```bash
~/.local/bin/openscad --backend=manifold --render
```
Agar hasil preview `.png` bersih (tanpa artefak z-fighting OpenCSG) dan export `.stl` cepat & valid.
