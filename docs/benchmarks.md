# Benchmarks

All on one PC, all on 2026-12-01. Treat them as one data point, not general results. "In world" means 5-second
samples with more than 1,000 draws; frame rates are the title's real frames unless stated.

| Part | |
|---|---|
| CPU | Intel Core i7-13700KF (8 P-cores / 16 threads + 8 E-cores; **no SSE4a**) |
| GPU | AMD Radeon RX 9070 XT 16 GB, Resizable BAR on |
| RAM | 32 GB (4 GB zram swap) |
| OS | Arch Linux, kernel 7.3.6, KDE Plasma (Wayland) |
| Runtime | GE-Proton 11-14 (Wine only; upstream's Mesa 26.3.1 RADV and vkd3d-proton patches), ntsync |

## Upstream xmem as it is (commit 37bb30f9, release build, ray tracing off)

| Run | Settings | In world | Notes |
|---|---|---|---|
| 1 | 2560x1440 | 11-37 fps, then 1.5-4 fps | Menus 100 fps. After about a minute "copy" time per frame rose to 200-560 ms while moving ~0.5 MB |
| 2 | 1920x1080 | swings 2-40 fps | VRAM was not full (2.2 GB free); the same copy stalls |
| 3 | 1920x1080, `VICTORY_PAGES=0` | avg 28.8, min 20.6, max 51.6 fps | Copy time 2-5 ms: **no stalls**. GPU page fault (device removed) after ~4 min |

The copy time is the refresh of buffer shadows from title memory. With page moving on, title memory had been moved into
VRAM (3.9 GB), and the CPU's reads of it went over PCIe. Upstream's own figure (about 44 fps at 1080p) is from a
Ryzen 9 5950X, which runs SSE4a natively.

## With patch 01 (SSE4a), same settings as run 3

| | Run 3 (no patch) | Run 4 (patch 01) |
|---|---|---|
| Average fps | 28.8 | **30.2** (median 28.8, slowest 10 % 23.4, max 66.5) |
| SSE4a emulations | 524,288 in 4 min | below the first report (65,536) over 7.5 min |
| Duration | ~4 min, then GPU fault | 7.5 min, closed normally |

## All patches, through the launcher (`--xmem`)

2560x1440 output, FSR 4 Performance (1280x720 rendered), FSR frame generation, FPS limit off, Anti-Lag + front-edge
sync, 16x anisotropic filtering, picture grading on, MangoHud.

| | |
|---|---|
| Real frames in world | 21-32 fps, about 27 on average |
| Shown frames (MangoHud) | 61.0 fps average over 134 s (1 % low 6.9, including loading) |
| Copy time | 3-9 ms (no stalls) |
| Frame generation | one generated frame per real frame; the UI layer kept out of interpolation |

For comparison, the standard build (anoyarou line + the companion repository's patches) averaged 28.2 fps at 2560x1440 /
FSR Quality with its 30 fps limit, and 25.1 fps with FSR frame generation.
