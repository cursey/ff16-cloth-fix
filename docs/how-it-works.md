# How it works

Character cloth and other secondary motion in Final Fantasy XVI is simulated by Square Enix's Bonamik solver. Addresses below are for `ffxvi.exe` 1.03. The mod finds the functions by signature (see `FF16ClothFix/Bonamik`).

## The bug

Each frame, the solver's timestep estimator (`0x1408B6674`) does three things:

1. It smooths the frame time, with a floor of 1/120 s.
2. It snaps the frame rate to the nearest of 20, 30, 40, 50 or 60 fps.
3. It slowly ramps a *reference timestep* toward 1/bucket.

The integrator then advances the cloth by that reference timestep every frame, whatever the real frame time was. Above 60 fps the bucket is stuck at 60, so every frame advances 1/60 s of cloth time. Measured at about 240 fps, the real frame time was 0.0041 s but the reference timestep was 0.0167 s: the cloth ran about 4x too fast. Between buckets (for example at 45 fps) the step is off by up to about 11%.

## Why fixing the timestep is not enough

Feeding the real frame time in makes the cloth advance by real time, but at high frame rates it still looks stiff and settles too fast. Two more things depend on the update rate:

- The solver does a fixed amount of constraint work per update, so more updates per second means stiffer cloth. The cloth is tuned for 30 updates per second, the solver's authored rate.
- Each character carries tuning sets for several frame rates, blended from a measured fps that only updates after 10 identical readings. With vsync off that rarely happens.

## The fix

- **Solver entry (`0x1408B6E24`):** each solver is stepped in fixed 1/30 s steps from its accumulated real time. On frames with no step due, the solver is called with dt = 0, which only re-outputs its pose. Backlog beyond Max Catch-Up Time is dropped, so a load doesn't fast-forward the cloth, while solvers the game updates only a few times a second still get all their time.
- **Interpolation:** after each step the mod captures every particle's output pose (rotation and position, in model space). Every frame, particles whose output hasn't changed since the last step are blended between the last two steps. Particles whose output does change are driven by animation and left alone. This renders smoothly at full frame rate, one step (33 ms) behind.
- **Resets:** on cutscene cuts and spawns the game asks a solver to reset (a flag at solver + 0x2B1E), and the solver only performs it on a call with a real timestep. When a reset is pending, the mod steps that call even if no step is due, forgets the captured poses and restarts the step phase. Otherwise the reset would wait for the next step and the cloth would blend from its pose before the cut.
- **Timestep estimator (`0x1408B6674`):** the reference timestep is fed the step actually taken instead of the fps bucket.
