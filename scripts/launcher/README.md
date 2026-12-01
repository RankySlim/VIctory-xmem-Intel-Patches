# GTA VI launcher (one folder, two builds)

`victory-gta6` starts the title under VIctory with Proton and gamescope. `victory-gta6 --xmem` runs the xmem build made
with this repository's patches; without it, the standard build of
[VIctory-Intel-RDNA4-Patches](https://github.com/RankySlim/VIctory-Intel-RDNA4-Patches). It finds everything relative to
its own folder, so the folder can be moved; the layout is in [docs/installation.md](../../docs/installation.md).

**Nothing here contains or downloads game files, keys or binaries.**

| File | What it does |
|---|---|
| `victory-gta6` | The launcher (installed as the `victory-gta6` command). `victory-gta6 --help` lists every option. |
| `gta6-menu` | The start window (GTK 4 / libadwaita). `--quick` is the small Quick Play window, with a Build row (Standard / xmem). Choices are saved in `Data/launcher-menu.json`; `--print` shows the command without a window. |
| `startup.sh` | Skips the opening screens with scripted Enter presses (`VICTORY_SKIP_OPENING=0` turns it off). |
| `install-icons.sh` | Makes the GTA VI icon (Desktop and app menu, opening Quick Play) and the `victory-gta6` command in `~/.local/bin`. |
| `victory-frametimes` | Turns MangoHud's per-frame log into a PresentMon-style CSV after a `--hud` run. |
| `victory-lab-report` | Builds a report folder after a `--lab` run (standard build only). |
| `victory-ab-report` | Reads a `--ab` speed-test log (standard build only). |
| `victory-rdna4-metrics` | Samples memory pressure and GPU memory to a `.csv` beside each log. |

## What `--xmem` changes

- Runtime `VIctory/runtime-xmem`, Wine prefix `Data/proton-xmem`, cache `Cache/xmem`. Saves and `live-settings.txt`
  (`Data/data`) are shared with the standard build.
- Runs Proton's `wine` directly, not through umu (umu would put Proton's own vkd3d-proton back into the prefix). The
  patched RADV (`runtime-xmem/mesa`) is given to the game only, not to gamescope.
- Carries over resolution, upscaler, frame generation, FPS limit, low latency, texture filtering, ray tracing and the
  log level, plus any `VICTORY_*` you set yourself; the standard build's other switches mean nothing to this tree and
  are dropped.
- `VICTORY_PAGES=0` (page moving off), `VICTORY_BVH_IN_PLACE=1`.
- Refuses `--lab`, `--ab`, `--kernel-watch` and the draw-distance probes (`--lod-probe*`, `--profile`), which need code
  that is not in these patches. `--warm-shaders` runs this build's `shaders` step.

## Main options

| Option | |
|---|---|
| `--output WxH` | Output size (the gamescope window too) |
| `--fsr quality\|balanced\|performance\|0` | FSR 4 upscaling |
| `--fg` / `--lsfg 2\|3\|4` / `--no-fg` | FSR frame generation / lsfg-vk (Lossless Scaling) frame generation / none |
| `--fps-limit off\|30\|20` | VIctory's frame clock |
| `--low-latency off\|antilag\|frontedge\|both` | AMD Anti-Lag and/or front-edge frame sync |
| `--aniso game\|4\|8\|16` | Anisotropic filtering forced on the title's trilinear samplers |
| `--rt` | Ray tracing |
| `--fullscreen`, `--no-gamescope`, `--no-gamemode` | Window handling |
| `--hud`, `--record`, `--record-on <monitor>` | MangoHud counter and per-frame log; screen recording |

## Tuned for one PC: change these on other hardware

| Where | Setting |
|---|---|
| `victory-gta6` | `VKD3D_FILTER_DEVICE_NAME='AMD Radeon RX 9070 XT'` and gamescope `--prefer-vk-device 1002:7550`: your GPU's name and PCI vendor:device ID (`lspci -nn`) |
| `victory-gta6` | `PROTONPATH`: the Proton build in `Proton/` |
| `victory-gta6` | `record_on=DP-2`: default monitor for `--record` |
| `victory-rdna4-metrics` | `0000:03:00.0`: the GPU's PCI address, for GPU memory samples |

System packages it uses: gamescope, gamemode, python3, GTK 4 + libadwaita (PyGObject), git, the ntsync kernel module;
optional MangoHud (`--hud`), gpu-screen-recorder (`--record`), lsfg-vk (`--lsfg`).
