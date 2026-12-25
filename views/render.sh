#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
render_png() {
    openscad --backend=Manifold --hardwarnings --render --projection=ortho \
        --camera="0,$2,0,0,0,0,$3" --imgsize="$4" --colorscheme=Tomorrow \
        -D "view=\"$1\"" -o "keyring_$1.png" render.scad
}

# View, camera centre Y, orthographic distance, pixel dimensions
render_png views 0  226.23028 3200,1800
render_png hand  21 502.73395 2300,2000
render_png angle 0  128.19716 1700,1700
render_png back  0  120.65615 1800,1600
