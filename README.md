# FF16 cloth frame-rate fix

Fixes Final Fantasy XVI (Steam, 1.03) cloth (Bonamik secondary motion) running faster and stiffer the higher the frame rate.

## The bug

Character cloth is simulated by Square Enix's Bonamik solver, not Havok Cloth. Each frame, the solver's timestep estimator (`0x1408b6674`) does three things:

1. It smooths the frame time, with a floor of 1/120 s.
2. It snaps the frame rate to the nearest of 20, 30, 40, 50 or 60 fps.
3. It slowly ramps a *reference timestep* toward 1/bucket.

The integrator (`0x1408aa03c`) then advances the cloth by `authoredFps/baseFps * referenceDt` every frame, whatever the real frame time was.

Above 60 fps the bucket is stuck at 60, so every frame advances 1/60 s of cloth time. Measured in the running game at about 240 fps: real dt was 0.0041 s, but the reference dt was 0.0167 s. Cloth ran about 4x faster than real time. Between buckets (for example 45 fps) the step is off by up to about 11%.

Full notes: Questlog `ff16-cloth-fix#bonamik-re-notes`.

## Why fixing the timestep alone is not enough

Correcting that timestep makes the cloth advance by real time (measured: 1.5 s of cloth step per real second at ~235 fps, versus 5.8 s unfixed). In game it still looked stiff and settled too fast at ~200 fps, and even capped at 60 fps. Two more things depend on the update rate:

- The solver does a fixed amount of constraint work per update, so more updates per second means stiffer cloth. The cloth appears tuned for 30 updates per second (the solver's authored rate, `+0x2b0c`, defaults to 30).
- Each character also carries tuning sets per frame rate (for example 15, 60 and 240 fps). They are blended from a measured fps that only updates after 10 identical readings, which rarely happens with vsync off.

## The fix

`ff16fix_logic.dll` hooks two Bonamik functions:

- **Solver entry `0x1408b6e24`:** the cloth is simulated in fixed 1/30 s steps (`fixed_hz=30`). Real frame time accumulates per solver. On frames with no step due, the solver is called with dt = 0, which only re-outputs its pose.
- **Interpolation (`interpolate=1`):** after each step the output pose of every particle (`+0x200` rotation, `+0x210` position, in model space) is captured. Every frame, particles whose output stayed frozen since the last step are blended between the last two steps. Particles whose output changes between steps are animation-driven and left alone. This renders smoothly at full frame rate with one step (33 ms) of latency.
- **Timestep estimator `0x1408b6674`:** the reference timestep is fed the real (here: fixed) step instead of the 20/30/40/50/60 fps bucket.

Confirmed in game at ~200 fps: the cloth swings and settles as it should and is as smooth as the rest of the scene. `enabled=0` gives vanilla behaviour for comparison. `fixed_hz=0` gives the timestep-only fix.

## Reloaded-II mod

`mod/ff16.clothfix` is the same fix as a C# [Reloaded-II](https://github.com/Reloaded-Project/Reloaded-II) mod. It finds the three Bonamik functions by signature, so it fails safe (logs and leaves the game alone) on an unknown game version.

Requirements: Reloaded-II with the .NET 9 Desktop Runtime, plus the `reloaded.sharedlib.hooks` and `Reloaded.Memory.SigScan.ReloadedII` mods.

```powershell
dotnet build mod/ff16.clothfix -c Release   # builds into $env:RELOADEDIIMODS\ff16.clothfix
```

Enable "FF16 Cloth Fix" for FINAL FANTASY XVI in Reloaded-II and launch the game from there. Settings are under the mod's Configure menu (stored in `Reloaded-II\User\Mods\ff16.clothfix\Config.json`) and apply to the running game when saved. Every 5 s the mod logs solver counts, fixed steps per second and blended particles to the Reloaded console and log.

Don't inject `ff16fix_inject.exe` into a game that runs the mod: both patch the same functions.

| Setting | ini key | Default |
| --- | --- | --- |
| Enabled | `enabled` | on |
| Simulation Rate (Hz) | `fixed_hz` | 30 |
| Interpolate | `interpolate` | on |
| Max Catch-Up Time (s) | (`max_steps` = 4 steps) | 0.25 |
| Min / Max Frame Time (s) | `min_dt` / `max_dt` | 0.002 / 0.05 |
| Time Scale | `time_scale` | 1 |
| Force Parameter Set (fps) | `param_fps` | 0 |
| Stats Log Interval (s) | `log_interval` | 5 |

## Build (injected C DLL)

```powershell
cmake -S . -B build -G Ninja -DCMAKE_C_COMPILER=clang -DCMAKE_BUILD_TYPE=RelWithDebInfo
cmake --build build
```

Everything goes to `build/bin`. Tested with clang + Ninja; MSVC is untested.

## Use

With the game running:

```powershell
build\bin\ff16fix_inject.exe          # load
build\bin\ff16fix_inject.exe --eject  # unload and restore the game code
```

Settings live in `build/bin/ff16fix.ini` (defaults in the repo's `ff16fix.ini`). `enabled=0` gives vanilla behaviour. The log is `build/bin/ff16fix.log`.

## Hot reload

`ff16fix_host.dll` is the stable part. It verifies the game's code bytes, patches the hooks and never reloads.

The host watches `ff16fix_logic.dll` and `ff16fix.ini`. If you rebuild the logic DLL or save the ini while the game runs, the host waits for in-flight calls to finish and unloads the old copy. It then loads a fresh copy of the DLL, so the linker can keep overwriting the original.

The host itself is locked while injected: to change `host.c`, eject, rebuild, then inject again.

## Layout

- `src/ff16fix.h`: host/logic interface
- `src/host/host.c`: patching, detours, hot reload
- `src/logic/logic.c`: the cloth fix (fixed-rate stepping, interpolation, timestep)
- `src/injector/injector.c`: load/eject
- `tools-src/`: read-only research tools: a sampling profiler (`sampler`), and a scanner for live Bonamik solver objects (`bnmscan`)
- `scripts/`: radare2 helpers (`r2c.sh` raw binary, `r2p.sh` saved full-analysis project), and `peread.py` for reading constants from the exe
- `analysis/`: disassembly dumps and scan results
