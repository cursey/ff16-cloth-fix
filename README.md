# FF16 cloth frame-rate fix

Fixes Final Fantasy XVI (Steam, 1.03) cloth (Bonamik secondary motion) running too fast above 60 fps.

## The bug

Character cloth is simulated by Square Enix's Bonamik solver, not Havok Cloth. Each frame, the solver's timestep estimator (`0x1408b6674`) does three things:

1. It smooths the frame time, with a floor of 1/120 s.
2. It snaps the frame rate to the nearest of 20, 30, 40, 50 or 60 fps.
3. It slowly ramps a *reference timestep* toward 1/bucket.

The integrator (`0x1408aa03c`) then advances the cloth by `authoredFps/baseFps * referenceDt` every frame, whatever the real frame time was.

Above 60 fps the bucket is stuck at 60, so every frame advances 1/60 s of cloth time. Measured in the running game at about 240 fps: real dt was 0.0041 s, but the reference dt was 0.0167 s. Cloth ran about 4x faster than real time. Between buckets (for example 45 fps) the step is off by up to about 11%.

Full notes: Questlog `ff16-cloth-fix#bonamik-re-notes`.

## The fix

Before the estimator runs, `ff16fix_logic.dll` does two things:

- It sets the reference timestep to the smoothed *real* frame time, using the game's own smoothing factor and clamped to `[min_dt, max_dt]`.
- It resets the bucket stability counter, so the game's ramp never pulls the timestep back to its bucket.

Measured on one solver over each wall-clock second at about 235 fps. The step is the cloth time the integrator advances; 1.5 is the authored 30/20 ratio.

| | calls/s | input dt per second | cloth step per second |
|---|---|---|---|
| game (`enabled=0`) | 233 | 1.00 s | 5.8 s (3.9x too fast) |
| fixed (`enabled=1`) | 235 | 1.00 s | 1.5 s (correct) |

This verifies the timestep only. **In game at ~200 fps the cloth still looks fast with this fix on**, so there is a second fps input.

### Second fps input (in progress)

Each character carries cloth tuning sets authored per frame rate (for example 15, 60 and 240 fps). The game blends them from a measured fps that only updates after 10 identical readings, which rarely happens with vsync off. Two debug settings in the ini help narrow this down:

- `time_scale`: multiplies the cloth timestep. Use 0.25 to prove the hook drives what you see.
- `param_fps`: forces the blend for that fps. 60 is the set tuned against a correct step.

## Build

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

Settings live in `build/bin/ff16fix.ini`. `enabled=0` only observes and logs. The log is `build/bin/ff16fix.log`.

## Hot reload

`ff16fix_host.dll` is the stable part. It verifies the game's code bytes, patches the hooks and never reloads.

The host watches `ff16fix_logic.dll` and `ff16fix.ini`. If you rebuild the logic DLL or save the ini while the game runs, the host waits for in-flight calls to finish and unloads the old copy. It then loads a fresh copy of the DLL, so the linker can keep overwriting the original.

The host itself is locked while injected: to change `host.c`, eject, rebuild, then inject again.

## Layout

- `src/ff16fix.h`: host/logic interface
- `src/host/host.c`: patching, detours, hot reload
- `src/logic/logic.c`: the cloth timestep fix
- `src/injector/injector.c`: load/eject
- `tools-src/`: read-only research tools: a sampling profiler (`sampler`), and a scanner for live Bonamik solver objects (`bnmscan`)
- `scripts/`: radare2 helpers (`r2c.sh` raw binary, `r2p.sh` saved full-analysis project), and `peread.py` for reading constants from the exe
- `analysis/`: disassembly dumps and scan results
