using System.Numerics;
using System.Runtime.InteropServices;

namespace FF16ClothFix.Bonamik;

/// <summary>
/// The fields of a Bonamik cloth solver (component sim + 0x7A0) that the fix reads or writes.
/// Offsets are for ffxvi.exe 1.03. See docs/how-it-works.md.
/// </summary>
[StructLayout(LayoutKind.Explicit)]
public unsafe struct BonamikSolver
{
    /// <summary>World position of the character root at the last simulated substep (0x1408BAB1C).</summary>
    [FieldOffset(0x10)] public Vector3 RootPosition;

    /// <summary>World position of the character root at the simulated substep before that.</summary>
    [FieldOffset(0x40)] public Vector3 PreviousRootPosition;

    /// <summary>Squared root move between substeps that the teleport check (0x1408B81A0) treats as a teleport.</summary>
    [FieldOffset(0x2AE8)] public float TeleportDistanceSquared;

    /// <summary>Exponential smoothing factor for the frame time. The game clamps it to [0.1, 1].</summary>
    [FieldOffset(0x8FC)] public float FrameTimeSmoothing;

    /// <summary>Frames the snapped fps bucket has been stable. After 10, the game ramps <see cref="ReferenceTimestep"/> toward the bucket.</summary>
    [FieldOffset(0x2AF4)] public uint BucketStableFrames;

    /// <summary>Smoothed frame time. The game floors it at 1/120 s.</summary>
    [FieldOffset(0x2AF8)] public float SmoothedFrameTime;

    /// <summary>The timestep the integrator advances by, whatever the real frame time was.</summary>
    [FieldOffset(0x2AFC)] public float ReferenceTimestep;

    /// <summary>The reset state bytes. Requested by the game on cuts and spawns, and by the teleport check.</summary>
    [FieldOffset(0x2B1C)] public BonamikResetFlags ResetFlags;

    [FieldOffset(0x2B38)] public BonamikParticle* ParticleArray;

    [FieldOffset(0x2B40)] public uint ParticleCount;

    /// <summary>Number of per-fps tuning sets authored for this character.</summary>
    [FieldOffset(0x33C0)] public uint ParameterSetCount;

    /// <summary>1 / fps that the per-fps tuning sets are blended for.</summary>
    [FieldOffset(0x3400)] public float ParameterFrameTime;

    /// <summary>Calls the measured fps has been stable. The game re-blends the tuning sets after 10.</summary>
    [FieldOffset(0x3408)] public uint ParameterStableFrames;

    public readonly Span<BonamikParticle> Particles => ParticleArray is null ? [] : new(ParticleArray, (int)ParticleCount);
}

/// <summary>
/// The solver's reset bytes (solver + 0x2B1C). The solver entry performs a pending reset on its
/// next call with a real timestep; a call with dt = 0 only snaps the cloth to its animation.
/// </summary>
/// <param name="ForceTeleport">The next teleport check treats the root move as a teleport, whatever its distance.</param>
/// <param name="Rebuild">The pending reset also rebuilds the cloth (0x1408B7410) and simulates in the reset call.</param>
/// <param name="ResetPending">A reset is due on the next call with a real timestep.</param>
/// <param name="JustReset">Set by a reset for the first step after it.</param>
/// <param name="HardReset">The pending reset snaps every particle to its animation instead of only stopping it.</param>
[StructLayout(LayoutKind.Sequential, Size = 5)]
public readonly record struct BonamikResetFlags(byte ForceTeleport, byte Rebuild, byte ResetPending, byte JustReset, byte HardReset)
{
    public bool IsClear => this == default;

    /// <summary>Compact form for logs: the letters of the set flags, or "-".</summary>
    public override string ToString() => IsClear
        ? "-"
        : string.Concat(ForceTeleport != 0 ? "T" : "", Rebuild != 0 ? "B" : "", ResetPending != 0 ? "P" : "",
            JustReset != 0 ? "J" : "", HardReset != 0 ? "H" : "");
}

/// <summary>One simulated bone. The solver writes its output pose in model space; the bone writer reads it from here.</summary>
[StructLayout(LayoutKind.Explicit, Size = 0x3A0)]
public struct BonamikParticle
{
    [FieldOffset(0x200)] public Quaternion OutputRotation;

    [FieldOffset(0x210)] public Vector3 OutputPosition;

    [FieldOffset(0x386)] private readonly byte _hasOutput;

    /// <summary>Set when the solver wrote a pose for the bone writer this call.</summary>
    public readonly bool HasOutput => _hasOutput != 0;
}
