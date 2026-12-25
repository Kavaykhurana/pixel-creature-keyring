#!/usr/bin/env bash
set -euo pipefail

if ! command -v openscad >/dev/null 2>&1; then
    printf '%s\n' 'OpenSCAD not found. Install a recent Manifold build from https://openscad.org/downloads.html and add openscad to PATH.' >&2
    exit 127
fi

cd -- "$(dirname -- "$0")"

export_part() {
    printf '\n%s\n' "$2"
    openscad --backend=Manifold --hardwarnings --summary=bounding-box \
        --export-format=binstl -D "part=\"$1\"" -o "$2" keyring.scad 2>&1
}

export_part all  keyring_single.stl
export_part body keyring_body.stl
export_part eyes keyring_eyes.stl
