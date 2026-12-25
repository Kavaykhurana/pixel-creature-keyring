# Pixel creature keyring

**45.00 × 39.25 × 6.80 mm** (X × Y × Z) including the loop and raised eyes.
The plain back sits at Z = 0. The body is 6.00 mm thick and the loop has a
4.50 mm through-hole. Import in millimetres at 100% scale.

<img src="keyring_front.png" alt="Front view of the orange keyring with four legs, two arms, two black square eyes and an open loop" width="360">

## Print settings

| Setting | Value |
| --- | --- |
| Material | PETG |
| Nozzle | 0.4 mm |
| Layer height | 0.2 mm, including the first layer |
| Walls | 4 |
| Top and bottom | 5 layers each |
| Infill | 30% gyroid |
| Orientation | Plain back on the bed, eyes facing up |
| Supports | None |

**Single extruder** · Load [keyring_single.stl](keyring_single.stl). Print layers
1–30 in orange. Change to black **before layer 31** (Z = 6.0–6.2 mm).
Only the eyes print on layers 31–34.

**Multi-colour** · Select [keyring_body.stl](keyring_body.stl) and
[keyring_eyes.stl](keyring_eyes.stl) together and import as **one object with
two parts**. Assign orange to the body and black to the eyes. Keep their shared
origin so both eyes start at Z = 6.0 mm. Do not drop the eyes separately to the bed.

## Rebuild

Use a recent [OpenSCAD build](https://openscad.org/downloads.html) with Manifold
and `--summary`. Put `openscad` on your PATH, then run `./build.sh` in this
folder. The script writes three binary STLs, prints their bounding boxes and
stops on OpenSCAD warnings. No model libraries are needed.

Edit the named dimensions in [keyring.scad](keyring.scad). The default
`part = "all"` starts the eyes at Z = 5.99 mm to fuse them into the body.
The separate exports meet at Z = 6.00 mm. Both versions end at Z = 6.80 mm.
The orange and black preview colours do not travel with STL files.

To regenerate the orthographic [front view](keyring_front.png), run

```sh
openscad --backend=Manifold --hardwarnings --render --projection=ortho \
  --camera=0,19.625,3.4,0,0,0,120 --imgsize=1500,1340 --colorscheme=Tomorrow \
  -D 'part="all"' -o keyring_front.png keyring.scad
```

## Checks on the supplied exports

| File | `part` | Bounding box (mm) | Closed components |
| --- | --- | --- | ---: |
| `keyring_single.stl` | `all` | 45.00 × 39.25 × 6.80 | 1 |
| `keyring_body.stl` | `body` | 45.00 × 39.25 × 6.00 | 1 |
| `keyring_eyes.stl` | `eyes` | 22.00 × 4.20 × 0.80 | 2 |

OpenSCAD 2026.12.25 reported Manifold `NoError` and zero warnings on export
and reimport. Every mesh edge had an oppositely directed mate. The eye file
contains both 4.2 mm squares at their assembled positions. The front view
shows four legs, two arms, two eyes and an open loop. These are digital checks.
