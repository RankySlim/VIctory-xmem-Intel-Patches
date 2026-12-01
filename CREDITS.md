# Credits

The patches in this repository are small changes on top of a large body of other people's work.

## The code these patches modify

- **[Marvisak/VIctory](https://github.com/Marvisak/VIctory)** by Marvisak and its contributors (GPL-3.0-or-later): the
  compatibility layer itself, including the loader, runtime services, Direct3D 12 back end and shader recompiler.
- **[lobomfz/VIctory-xmem](https://github.com/lobomfz/VIctory-xmem)** and its contributors: the line these patches are made
  against (commit `37bb30f9`), including its patched Mesa RADV (the title's memory mapped straight into the GPU), its
  vkd3d-proton and Wine patches and its setup scripts. Its README credits the forks it carries: avatarmanz/VIctory-7900XTX,
  fxceless/victory-fork, DexNom/VIctory, Belobug/VIctory-Belobug-AMD, FQY55kai/ZJOU-VICTORY, myokex/victory-amd,
  triippywhale/VIctory-7900XTX, trustno1-coder/VIctory-NVIDIA, PastiiJay/klbf-lab, Geckomacabre, cxy0072019-sketch and others.
  Those credits apply in full to everything these patches build on.
- **[anoyarou/VIctory-RDNA4-linux](https://github.com/anoyarou/VIctory-RDNA4-linux)** by Anoyarou: patches 02-04 are its
  commits `cfab69c`, `91614a7` and `8503a09`, unchanged and with their author kept. They port FSR frame generation from
  **Slaktarn700/SlaktarnVI**. Patch 05 adapts them to this tree.
- Patches 01 and 06 come from [VIctory-Intel-RDNA4-Patches](https://github.com/RankySlim/VIctory-Intel-RDNA4-Patches) and
  later work on the same tree, moved onto xmem.
- The patches touch these upstream files and contain parts of them as context lines; their copyright stays with their authors.

## Ideas and techniques

- **AMD FidelityFX** (MIT): FSR 4 / FSR 3.1 and frame generation, used through the PC SDK (not included). The menu's
  sharpening follows AMD's Contrast Adaptive Sharpening (CAS) and was written anew.
- **AMD Anti-Lag**, reached through vkd3d-proton's `IAmdExtAntiLagApi` and `VK_AMD_anti_lag` in RADV.
- Front-edge frame sync follows the idea of RTSS's front-edge sync.
- The SSE4a fix uses the same replace-at-first-fault approach as upstream's existing `clzero` handling.

## Tools the launcher runs (none included)

[GE-Proton](https://github.com/GloriousEggroll/proton-ge-custom) (GloriousEggroll), [Proton](https://github.com/ValveSoftware/Proton) and
Wine, [umu-launcher](https://github.com/Open-Wine-Components/umu-launcher) (standard build only),
[vkd3d-proton](https://github.com/HansKristian-Work/vkd3d-proton), [Mesa](https://gitlab.freedesktop.org/mesa/mesa) (RADV),
[DXVK](https://github.com/doitsujin/dxvk) (its `dxgi.dll`), [gamescope](https://github.com/ValveSoftware/gamescope),
[GameMode](https://github.com/FeralInteractive/gamemode), [MangoHud](https://github.com/flightlessmango/MangoHud),
[gpu-screen-recorder](https://git.dec05eba.com/gpu-screen-recorder/about/) (dec05eba), GTK 4 / libadwaita (the start window)
and, optionally, [lsfg-vk](https://github.com/PancakeTAS/lsfg-vk), which needs your own copy of Lossless Scaling.

## How this was made

The patches, scripts and documentation were written with [Claude Code](https://claude.com/claude-code).
