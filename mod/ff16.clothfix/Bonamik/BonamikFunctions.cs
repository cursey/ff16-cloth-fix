using Reloaded.Hooks.Definitions.X64;

namespace ff16.clothfix.Bonamik;

/// <summary>
/// Bonamik functions the fix hooks or calls, with signatures unique in ffxvi.exe 1.03.
/// </summary>
public static unsafe class BonamikFunctions
{
    /// <summary>Solver entry (0x1408B6E24), called once per cloth update. A dt below 1e-8 skips simulation but still outputs the pose.</summary>
    [Function(CallingConventions.Microsoft)]
    public delegate void Solve(BonamikSolver* solver, float dt, byte flag);

    /// <summary>Per-substep timestep estimator (0x1408B6674). Snaps the frame rate to 20/30/40/50/60 fps and ramps the reference timestep toward it.</summary>
    [Function(CallingConventions.Microsoft)]
    public delegate void UpdateTimestep(BonamikSolver* solver, float* dt, float* step, float* frameNorm, float* scaledDt);

    public const string SolveSignature =
        "48 8B C4 48 89 58 08 48 89 70 10 44 88 40 18 57 41 54 41 55 41 56 41 57 48 81 EC 80 00 00 00 " +
        "C5 F8 29 70 C8 48 8B D9 C5 F8 29 78 B8 C5 78 29 40 A8 C5 7A 10 05 ?? ?? ?? ?? C5 BA C2 C1 01";

    public const string UpdateTimestepSignature =
        "48 8B C4 48 89 58 08 48 89 68 10 48 89 70 18 57 41 56 41 57 48 83 EC 60 C5 FA 10 0D ?? ?? ?? ?? " +
        "C5 FA 10 A1 F8 2A 00 00";

    /// <summary>Re-blends the live tuning from the per-fps sets, for fps = 1 / <see cref="BonamikSolver.ParameterFrameTime"/> (0x1408B7B90).</summary>
    public const string ApplyParameterRateSignature =
        "48 89 5C 24 08 57 48 83 EC 60 48 8D 99 E4 17 00 00 C5 F8 29 74 24 50 48 8B F9 C5 F8 29 7C 24 40 " +
        "48 8B CB E8 ?? ?? ?? ?? 44 8B 8F C0 33 00 00";
}
