# Washer stamping jig

OpenSCAD DIY helper for stamping washers — base + single/double plugs.

**Live face:** https://ihelpmaybe.github.io/washer-stamping-jig/  
**Model:** [`base-jig.scad`](./base-jig.scad) · reference [`image.png`](./image.png)

## Remix / attribution

This kit is a **remix** of:

**[Blockmit Cold Wallet Washer Stamping Jig Customizer](https://www.printables.com/model/719092-blockmit-cold-wallet-washer-stamping-jig-customize)** by **muchtall** on Printables  

That model is an OpenSCAD customizer for washer OD/ID (imported from Thingiverse; described as an OpenSCAD remix of the Blockmit jig). Upstream lineage stays with muchtall / Blockmit — this repo is downstream packaging + face.

## What you get

- Indexing base with flared mouth for the washer pocket  
- Single-hole and double-hole tapered plugs  
- Tunable washer diameter, hole, thickness, notch count  

Not a wallet, tip jar, or chain product. No keys, no env files, no personal paths.

## Use

1. Download [`base-jig.scad`](./base-jig.scad) (the jig model — not the OpenSCAD installer).
2. Open it in [OpenSCAD](https://openscad.org/).
3. Set the `generate_*_stl` flags and washer parameters at the top of the file.
4. Render (F6) → export STL → print / machine as you like.

Default washer sketch in-file: **32 mm** OD · **8 mm** hole · **2 mm** thick · **20** index notches.

## License

MIT — see [LICENSE](./LICENSE). Respect upstream Printables / author terms when redistributing the design lineage.
