# Pixel creature keyring • Graphify report

The [project graph](graph.json) connects the [OpenSCAD model](../keyring.scad),
[export script](../build.sh), [printing instructions](../README.md) and
[front view](../keyring_front.png). It contains 20 nodes, 31 edges and one
group relationship. Graphify found no missing or dangling endpoints, duplicate
edges, collapsed edges or self-loops.

## Where to make a change

| Change | Start here | Related output |
| --- | --- | --- |
| Arm span or leg spacing | `silhouette()` in `keyring.scad` | Both body and single STLs |
| Corner radii or loop hole | `outline()` | The same outline feeds all seven body slices |
| Stepped edges | `planes` and `insets` in `body()` | Matching steps on the front and back |
| Eye placement or height | `eye_x`, `eye_bottom`, `eye_top` and `eyes()` | Both eyes and single STLs |
| File selection | `export_part()` in `build.sh` | One fused mesh or two aligned colour parts |

## Graphify communities

| Group | Nodes | Cohesion |
| --- | ---: | ---: |
| OpenSCAD model and build | 7 | 0.43 |
| Silhouette and loop | 6 | 0.47 |
| Print settings and colour changes | 4 | 0.50 |
| Raised eyes | 3 | 0.67 |

## Coverage

Graphify extracted the shell structure. Source and image review supplied
the OpenSCAD modules, README relationships and visible features. The three
STL nodes refer to the files named by the build and README. Their mesh checks
are recorded separately in the README. Of the 31 edges, 27 come directly from
the files and four associate visible features with their likely source modules
at confidence 0.95. Graphify recorded zero external API tokens for the local run.
This figure excludes assistant review.

Run these commands in the project folder with Graphify to inspect the
model's six connections and trace the build back to the silhouette.

```sh
graphify explain keyring_model
graphify path build_sh__entry keyring_silhouette
```
