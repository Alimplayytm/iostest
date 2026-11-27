"""Generate an opaque 1024px iOS icon without third-party dependencies."""

from pathlib import Path
import struct
import zlib


def chunk(kind: bytes, data: bytes) -> bytes:
    checksum = zlib.crc32(kind + data) & 0xFFFFFFFF
    return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", checksum)


def main() -> None:
    size = 1024
    pixels = bytearray()
    for y in range(size):
        pixels.append(0)  # PNG scanline filter: none.
        for x in range(size):
            is_plus = (
                448 <= x < 576 and 256 <= y < 768
            ) or (
                256 <= x < 768 and 448 <= y < 576
            )
            if is_plus:
                pixels.extend((255, 255, 255))
            else:
                fraction = (x + y) / (2 * (size - 1))
                pixels.extend((
                    round(23 + fraction * 23),
                    round(31 + fraction * 33),
                    round(69 + fraction * 79),
                ))

    png = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", struct.pack(">IIBBBBB", size, size, 8, 2, 0, 0, 0))
        + chunk(b"IDAT", zlib.compress(bytes(pixels), 9))
        + chunk(b"IEND", b"")
    )
    root = Path(__file__).resolve().parents[1]
    destination = root / "TapCounter/Assets.xcassets/AppIcon.appiconset/AppIcon.png"
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_bytes(png)
    print(f"Generated {destination.name}: {len(png)} bytes")


if __name__ == "__main__":
    main()
