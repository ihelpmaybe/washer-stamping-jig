# Washer stamping jig

OpenSCAD DIY helper for stamping washers — base + single/double plugs.

**Live face:** https://ihelpmaybe.github.io/washer-stamping-jig/  
**Model:** [`base jig.scad`](./base%20jig.scad) · reference [`image.png`](./image.png)

## What you get

- Indexing base with flared mouth for the washer pocket  
- Single-hole and double-hole tapered plugs  
- Tunable washer diameter, hole, thickness, notch count  

Not a wallet, tip jar, or chain product. No keys, no env files, no personal paths.

## Use

1. Open `base jig.scad` in [OpenSCAD](https://openscad.org/).
2. Set the `generate_*_stl` flags and washer parameters at the top of the file.
3. Render (F6) → export STL → print / machine as you like.

Default washer sketch in-file: **32 mm** OD · **8 mm** hole · **2 mm** thick · **20** index notches.

## License

MIT — see [LICENSE](./LICENSE).
