import re
import sys
import colorsys
from PIL import Image, ImageDraw

DIR = sys.argv[1] if len(sys.argv) > 1 else '/Users/deck/repositories/3d-print-studio/models/wiiu-adapter-box/slice/'
GCODE = DIR + 'plate_1.gcode'
OUT = DIR
BED = 250.0
SCALE = 3
MARGIN = 20

segs = []
x = y = z = 0.0
maxz = 0.0
pat = re.compile(r'([XYZE])(-?\d*\.?\d+)')
for line in open(GCODE, errors='ignore'):
    if not (line.startswith('G1 ') or line.startswith('G0 ')):
        continue
    vals = dict(pat.findall(line.split(';')[0]))
    nx = float(vals.get('X', x)); ny = float(vals.get('Y', y)); nz = float(vals.get('Z', z))
    e = float(vals.get('E', 0))
    if e > 0 and (nx != x or ny != y):
        if 0 <= x <= BED and 0 <= y <= BED and 0 <= nx <= BED and 0 <= ny <= BED:
            segs.append((x, y, nx, ny, z))
            maxz = max(maxz, z)
    x, y, z = nx, ny, nz

print('segments:', len(segs), 'max_z:', maxz)

W = int(BED * SCALE) + 2 * MARGIN
img = Image.new('RGB', (W, W), (24, 26, 32))
d = ImageDraw.Draw(img)
d.rectangle([MARGIN - 1, MARGIN - 1, MARGIN + BED * SCALE, MARGIN + BED * SCALE], outline=(70, 74, 86))
for (x0, y0, x1, y1, zz) in segs:
    h = 0.62 - 0.62 * (zz / maxz)
    r, g, b = colorsys.hsv_to_rgb(h, 0.75, 0.95)
    col = (int(r * 255), int(g * 255), int(b * 255))
    d.line([MARGIN + x0 * SCALE, MARGIN + (BED - y0) * SCALE,
            MARGIN + x1 * SCALE, MARGIN + (BED - y1) * SCALE], fill=col, width=1)
img.save(OUT + 'slice_top.png')

SW = int(BED * SCALE) + 2 * MARGIN
SH = int(60 * SCALE) + 2 * MARGIN
img2 = Image.new('RGB', (SW, SH), (24, 26, 32))
d2 = ImageDraw.Draw(img2)
for (x0, y0, x1, y1, zz) in segs:
    h = 0.62 - 0.62 * (zz / maxz)
    r, g, b = colorsys.hsv_to_rgb(h, 0.75, 0.95)
    col = (int(r * 255), int(g * 255), int(b * 255))
    d2.line([MARGIN + x0 * SCALE, SH - MARGIN - zz * SCALE,
             MARGIN + x1 * SCALE, SH - MARGIN - zz * SCALE], fill=col, width=1)
img2.save(OUT + 'slice_side.png')
print('saved slice_top.png, slice_side.png')
