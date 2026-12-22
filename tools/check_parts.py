"""Render every GeeKitar print part and check its physical bounds."""

from __future__ import annotations

import argparse
import shutil
import struct
import subprocess
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PARTS = (
    "shell_left", "shell_right", "cradle_left", "cradle_right",
    "rear_left", "rear_right", "display_blank", "speaker_blank", "speaker_blank_right", "midi_plate", "stop_coupon",
    "midi_gauge", "seam_joiner", "landingship_tray", "powerbank_tray",
    "desk_side", "desk_side_right", "strap_side", "strap_side_right",
    "io_blank", "insert_coupon", "retainer_coupon",
    "grille_left", "grille_right", "centre", "speaker_seat", "speaker_bridge",
    "seam_rear", "cable_tray", "skin_left", "skin_right", "led_left", "led_right", "diffuser",
)
LIMIT_MM = 260.0


def bounds_from_stl(path: Path) -> tuple[float, float, float]:
    raw = path.read_bytes()
    if not raw:
        raise ValueError(f"{path.name}: STL is empty")
    lo = [float("inf")] * 3
    hi = [float("-inf")] * 3
    if len(raw) >= 84 and len(raw) == 84 + struct.unpack_from("<I", raw, 80)[0] * 50:
        facets = struct.unpack_from("<I", raw, 80)[0]
        vertices = (
            struct.unpack_from("<fff", raw, 84 + index * 50 + 12 + vertex * 12)
            for index in range(facets) for vertex in range(3)
        )
    else:
        vertices = (
            tuple(float(value) for value in line.split()[1:])
            for line in raw.decode("ascii").splitlines()
            if line.lstrip().startswith("vertex ")
        )
    count = 0
    for xyz in vertices:
        count += 1
        for axis, value in enumerate(xyz):
            lo[axis] = min(lo[axis], value)
            hi[axis] = max(hi[axis], value)
    if not count:
        raise ValueError(f"{path.name}: STL has no vertices")
    return tuple(hi[i] - lo[i] for i in range(3))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, help="Retain the checked STL files")
    args = parser.parse_args()
    executable = shutil.which("openscad.com") or shutil.which("openscad")
    nightly = Path(r"C:\Program Files\OpenSCAD (Nightly)\openscad.com")
    if not executable and nightly.is_file():
        executable = str(nightly)
    if not executable:
        raise SystemExit("OpenSCAD CLI not found in PATH")
    with tempfile.TemporaryDirectory(prefix="geekitar-") as temp:
        folder = (args.output or Path(temp)).resolve()
        folder.mkdir(parents=True, exist_ok=True)
        for part in PARTS:
            output = folder / f"{part}.stl"
            # STL has no colour. Keep the engraved recesses for the single-colour option.
            command = [executable, "--export-format", "binstl", "-o", str(output),
                       "-D", f'part="{part}"', "-D", 'panel_layer="base"', str(ROOT / "geekitar.scad")]
            result = subprocess.run(command, cwd=ROOT, text=True, capture_output=True, check=False)
            if result.returncode or "ERROR:" in result.stderr:
                raise SystemExit(f"{part}: OpenSCAD failed\n{result.stderr}")
            size = bounds_from_stl(output)
            print(f"{part:20} {size[0]:6.1f} × {size[1]:6.1f} × {size[2]:6.1f} mm")
            if max(size) > LIMIT_MM + 0.01:
                raise SystemExit(f"{part}: exceeds {LIMIT_MM:g} mm print limit")


if __name__ == "__main__":
    main()
