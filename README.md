# FF16 Cloth Fix

A [Reloaded-II](https://github.com/Reloaded-Project/Reloaded-II) mod for Final Fantasy XVI (Steam, 1.03) that makes character cloth move the same at any frame rate.

The game's cloth runs faster and stiffer the higher the frame rate: at 240 fps it moves about 4x too fast. This mod simulates the cloth in fixed 1/30 s steps, the rate it was tuned for, and blends between steps so it still renders smoothly at full frame rate. See [how it works](docs/how-it-works.md).

## Install

1. Install Reloaded-II and add `ffxvi.exe` to it.
2. Download the `.7z` from the [latest release](https://github.com/cursey/ff16-cloth-fix/releases/latest) and drag it onto the Reloaded-II window. Reloaded-II offers to fetch the two mods it depends on and keeps it up to date.
3. Enable **FF16 Cloth Fix** for Final Fantasy XVI and launch the game from Reloaded-II.

The mod finds the game code it patches by signature. On a game version it doesn't recognize, it logs that and leaves the game alone.

## Settings

Right-click the mod in Reloaded-II and choose **Configure**. Saved settings apply to the running game.

| Setting | Default | |
| --- | --- | --- |
| Enabled | on | Off restores the game's own cloth timing, for comparison. |
| Simulation Rate (Hz) | 30 | Cloth step rate. 0 steps once per frame and only corrects the timestep. |
| Interpolate | on | Blends the pose between steps, following the body every frame. |
| Max Catch-Up Time (s) | 0.25 | Longer hitches, such as loads, are dropped instead of simulated. |

The **Per-Frame Mode** and **Debug** settings are for testing. Every 5 s the mod logs cloth statistics to the Reloaded-II console.

## Build

Needs the .NET 9 SDK or later.

```powershell
dotnet build -c Release
```

With Reloaded-II installed, this builds straight into its Mods folder. `./Publish.ps1` packages a Reloaded-II release (with update metadata) into `Publish/ToUpload`.

## License

[MIT](LICENSE)
