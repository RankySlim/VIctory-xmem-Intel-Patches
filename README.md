# VIctory xmem Intel Patches

Hardware compatibility and feature patches for [lobomfz/VIctory-xmem](https://github.com/lobomfz/VIctory-xmem), the
VIctory line in which a patched RADV driver maps the title's memory straight into the GPU, for Intel processors and AMD
RDNA 4 graphics cards under Linux.

Developed for an Intel Core i7-13700KF and AMD Radeon RX 9070 XT running Arch Linux. Companion to
[VIctory-Intel-RDNA4-Patches](https://github.com/RankySlim/VIctory-Intel-RDNA4-Patches), which carries the same work for
the anoyarou/VIctory-RDNA4-linux line.

This repository distributes reviewed compatibility patches, performance tools and documentation only. It does not
distribute the complete upstream compatibility layer, game files, proprietary binary tables, encryption keys or game
licence emulation code.

All applicable upstream copyright notices and open-source licensing requirements are retained.

This project is experimental and is not affiliated with Rockstar Games, Take-Two Interactive, Microsoft or AMD.

## What is here

| | Path | Status |
|---|---|---|
| **Intel SSE4a fix**: the title's AMD-only `extrq`/`insertq` instructions, which fault on Intel CPUs, are replaced by equivalent code at their first fault | [`patches/01-intel-sse4a.patch`](patches/01-intel-sse4a.patch) | Tested in game: emulations ~10,000/s → none after the first |
| **FSR frame generation** (by Anoyarou, from SlaktarnVI), UI kept out of interpolation, HUD-less switch | [`patches/02`](patches/02-fsr-frame-generation.patch)–[`04`](patches/04-frame-generation-hudless-switch.patch) | Upstream commits `cfab69c`, `91614a7`, `8503a09`, unchanged |
| Frame generation on xmem: two small adjustments to this tree | [`patches/05-frame-generation-on-xmem.patch`](patches/05-frame-generation-on-xmem.patch) | In use |
| **F10 in-game menu** (resolution, upscaler, frame generation, FPS limit, low latency, texture filtering, picture grading, FSR sharpness, stats), **FSR at any output size**, **AMD Anti-Lag + front-edge frame sync**, **forced anisotropic filtering** | [`patches/06-menu-fsr-output-latency-filtering.patch`](patches/06-menu-fsr-output-latency-filtering.patch) | In use |
| **Launcher** and start window: `--xmem` runs this build beside the standard one; FSR or Lossless Scaling frame generation; page moving off | [`scripts/launcher/`](scripts/launcher/README.md) | In use |
| Installation | [`docs/installation.md`](docs/installation.md) | |
| Measured results | [`docs/benchmarks.md`](docs/benchmarks.md) | |

## Quick start

```bash
git clone https://github.com/lobomfz/VIctory-xmem.git
cd VIctory-xmem
git checkout -b intel-xmem 37bb30f9
git am /path/to/VIctory-xmem-Intel-Patches/patches/0*.patch
```

Then build and set up as in [docs/installation.md](docs/installation.md). The patches are `git format-patch` files made
against that exact commit of [lobomfz/VIctory-xmem](https://github.com/lobomfz/VIctory-xmem). They are checked to apply
cleanly there, to give the tree that was played, to build, and to pass their unit tests.

## What you need from elsewhere

You get the upstream project yourself from its public repository. These patches modify it and need it to do anything.
The upstream project is a complete compatibility layer with its own contents, licence and policies, including the parts
this repository leaves out. Read its README before you use it. You also need your own copy of the game: nothing here
contains or downloads game files, binaries or keys, and no compiled builds are published.

## Licence

The patches modify GPL-3.0-or-later code and are released under the same licence, as are the scripts and documentation
here. See [LICENSE](LICENSE). Credits: [CREDITS.md](CREDITS.md).

## Legal and intended use

This repository is for software interoperability, hardware compatibility research and performance testing on Linux.
Users are responsible for obtaining their software lawfully and complying with applicable laws. All third-party
trademarks belong to their respective owners. The material is experimental and provided without warranty, as described
in the GPL-3.0.
