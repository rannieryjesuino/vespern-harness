# Worked example: calibrate four synthetic plates

These images contain only a silhouette-shaped rectangle and landmark markers. They test camera registration without requiring reference art. Production still requires approved art and manually chosen landmarks.

The [CSV](worked-example.csv) contains four nominal views. The horizontal axis, top, and base have different positions in each 240 × 320 image. Use this code to create the PNGs in a fresh `plates` folder next to a copy of the CSV. Save it as `make-plates.py`, then run `python make-plates.py`.

```python
import csv
from pathlib import Path
import struct
import zlib

width, height = 240, 320
folder = Path("plates")
folder.mkdir()

def chunk(kind, data):
    return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))

with Path("worked-example.csv").open(newline="", encoding="utf-8") as handle:
    for row in csv.DictReader(handle):
        axis, top, base = (int(row[key]) for key in ("axis_x", "top_y", "base_y"))
        pixels = bytearray()
        for y in range(height):
            pixels.append(0)
            for x in range(width):
                if (x == axis and top <= y <= base) or (y in (top, base) and abs(x-axis) < 12):
                    pixels.append(255)
                else:
                    pixels.append(125 if abs(x-axis) < 27 and top < y < base else 26)
        png = b"\x89PNG\r\n\x1a\n"
        png += chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 0, 0, 0, 0))
        png += chunk(b"IDAT", zlib.compress(pixels))
        png += chunk(b"IEND", b"")
        (folder / row["file"]).write_bytes(png)
```

Run the published script against those files. Replace the first path below with the actual path to the mirror's calibration script if you are working in a separate folder.

```sh
blender --background --offline-mode --factory-startup --disable-autoexec --python-exit-code 1 --python .agents/skills/produce-block-style-3d/scripts/calibrate.py -- worked-example.csv plates registration.blend
```

Open the new Blender file and select each scene camera in turn. Enter camera view with overlays enabled. Confirm the white top and base marks line up on the same study axis. Check that every background is packed and that the scene contains only cameras. The script tests registration numerically. It cannot tell whether landmarks on production art are anatomically equivalent.
