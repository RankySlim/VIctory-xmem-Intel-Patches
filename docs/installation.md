# Installation

These patches are not a complete program. You apply them to a checkout of the upstream project, build it yourself, and
supply your own copy of the game.

## 1. Get the upstream project at the tested commit

The patches are made against one commit of [lobomfz/VIctory-xmem](https://github.com/lobomfz/VIctory-xmem):
`37bb30f9` (2026-11-30). Newer upstream commits may not apply.

```bash
git clone https://github.com/lobomfz/VIctory-xmem.git
cd VIctory-xmem
git checkout -b intel-xmem 37bb30f9
```

## 2. Apply the patches

```bash
git am /path/to/VIctory-xmem-Intel-Patches/patches/0*.patch       # all six
```

| Patch | Needs | What you get |
|---|---|---|
| `01-intel-sse4a.patch` | - | The fix for Intel CPUs. `VICTORY_PATCH_SSE4A=0` turns it off. |
| `02`-`04` | - | FSR frame generation (Anoyarou's upstream commits, unchanged) |
| `05-frame-generation-on-xmem.patch` | 02-04 | Frame generation builds on this tree |
| `06-menu-fsr-output-latency-filtering.patch` | 02-05 | F10 menu, FSR at any output size, Anti-Lag / front-edge sync, anisotropic filtering |

Checked on 2026-12-01: all six apply with `git am` to a fresh clone at that commit, and the result is identical to the
tree that was built, played and tested. `git am` reports one blank line at the end of a file; it is harmless.

## 3. Build

Follow upstream's README: `./setup.sh` fetches and builds its Mesa, vkd3d-proton and a Windows SDK (the SDK step asks you
to accept Microsoft's licence). Frame generation is compiled only into the diagnostics build, so build that one:

```bash
./setup.sh
PROFILE=diag ./build.sh build        # -> target/x86_64-pc-windows-msvc/diag/victory.exe
```

To use a Proton build instead of system Wine, set `PROTON=/path/to/proton` in `run.conf` first.

Upstream's own `./run.sh shaders` and `./run.sh play` work as before. To use the launcher here instead, continue below.

## 4. Lay out the folder for the launcher

The launcher finds everything relative to its own folder (see [scripts/launcher/README.md](../scripts/launcher/README.md)):

```
<folder>/
  Launcher/                 the scripts from scripts/launcher/
  Game/                     your own dump of the title
  VIctory/runtime-xmem/
    victory.exe             target/x86_64-pc-windows-msvc/diag/victory.exe
    dxcompiler.dll dxil.dll deps/dxc/ of the checkout
    fidelityfx/             amd_fidelityfx_upscaler_dx12.dll and amd_fidelityfx_framegeneration_dx12.dll
                            (FidelityFX SDK v2.4.0, Kits/FidelityFX/signedbin), with msvcp140.dll,
                            vcruntime140.dll and vcruntime140_1.dll
    mesa/                   deps/mesa-inst/lib and deps/mesa-inst/share of the checkout
  Proton/GE-Proton11-14-victory-dmabuf/   or edit PROTONPATH in the launcher
  Data/proton-xmem/         a copy of the checkout's local/prefix (made by setup.sh)
  Data/data/  Cache/  Logs/ made on first start
```

In `mesa/share/vulkan/icd.d/radeon_icd.x86_64.json`, set `"library_path": "../../../lib/libvulkan_radeon.so"` so the
folder can be moved. Then:

```bash
Launcher/install-icons.sh       # the GTA VI icon (start window) and the victory-gta6 command
victory-gta6 --xmem --warm-shaders
victory-gta6 --xmem --output 2560x1440 --fsr quality --fg
```

The standard build (`VIctory/runtime`, `VIctory/settings`, `Proton/umu`) is only needed without `--xmem`: see
[VIctory-Intel-RDNA4-Patches](https://github.com/RankySlim/VIctory-Intel-RDNA4-Patches).

## Settings worth knowing

| | |
|---|---|
| `VICTORY_PAGES=0` | Set by `--xmem`. With upstream's page moving on, frames stalled for 200-500 ms on this PC (see benchmarks). `VICTORY_PAGES=1` in the environment turns it back on. |
| `--fps-limit off` | xmem's own frame clock then runs at 10 ms (upstream's default), so the title is capped at 100 fps. |
| F10 / View + Menu | The in-game menu. Picture settings apply at once; the rest, marked `*`, at the next start. Saved in `Data/data/live-settings.txt`, which the start window and launcher share. |
