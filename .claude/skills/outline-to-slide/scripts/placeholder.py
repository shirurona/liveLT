#!/usr/bin/env python3
"""スライド用の仮画像（PNG）を作る。

使い方: python3 placeholder.py images/xxx.png landscape|portrait
  landscape = 1200x900 (4:3), portrait = 900x1200 (3:4)
"""
import struct
import sys
import zlib
from pathlib import Path

SIZES = {"landscape": (1200, 900), "portrait": (900, 1200)}
BG = (0xFF, 0xF7, 0xFA)    # custom.css の --color-soft
LINE = (0xD7, 0xDC, 0xE0)  # custom.css の --color-line
INSET = 24
THICKNESS = 8
DASH = 40
GAP = 24


def is_border(x, y, width, height):
    left, top = INSET, INSET
    right, bottom = width - INSET - 1, height - INSET - 1
    if not (left <= x <= right and top <= y <= bottom):
        return False
    on_vertical = x < left + THICKNESS or x > right - THICKNESS
    on_horizontal = y < top + THICKNESS or y > bottom - THICKNESS
    if on_horizontal and (x - left) % (DASH + GAP) < DASH:
        return True
    if on_vertical and (y - top) % (DASH + GAP) < DASH:
        return True
    return False


def render(width, height):
    rows = bytearray()
    for y in range(height):
        rows.append(0)
        for x in range(width):
            rows.extend(LINE if is_border(x, y, width, height) else BG)
    return bytes(rows)


def chunk(kind, data):
    body = kind + data
    return struct.pack(">I", len(data)) + body + struct.pack(">I", zlib.crc32(body))


def write_png(path, width, height):
    header = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    png = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", header)
        + chunk(b"IDAT", zlib.compress(render(width, height), 9))
        + chunk(b"IEND", b"")
    )
    path.write_bytes(png)


def main():
    if len(sys.argv) != 3 or sys.argv[2] not in SIZES:
        sys.exit("usage: placeholder.py <output.png> landscape|portrait")
    path = Path(sys.argv[1])
    if path.exists():
        sys.exit(f"skip: {path} already exists")
    path.parent.mkdir(parents=True, exist_ok=True)
    write_png(path, *SIZES[sys.argv[2]])
    print(f"created: {path} {SIZES[sys.argv[2]][0]}x{SIZES[sys.argv[2]][1]}")


if __name__ == "__main__":
    main()
