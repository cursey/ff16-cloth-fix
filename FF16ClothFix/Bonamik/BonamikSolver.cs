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
    public const int LiveParameterCount = 29;

    /// <summary>World position of the character root at the last simulated substep (0x1408BAB1C).</summary>
    [FieldOffset(0x10)] public Vector3 RootPosition;

    /// <summary>World position of the character root at the simulated substep before that.</summary>
    [FieldOffset(0x40)] public Vector3 PreviousRootPosition;

    /// <summary>Squared root move between substeps that the teleport check (0x1408B81A0) treats as a teleport.</summary>
    [FieldOffset(0x2AE8)] public float TeleportDistanceSquared;

    /// <summary>Exponential smoothing factor for the frame time. The game clamps it to [0.1, 1].</summary>
    [FieldOffset(0x8FC)] public float FrameTimeSmoothing;

    /// <summary>Live tuning: per-group weight of the root-rotation carry (0x1408B7700), indexed by <see cref="BonamikParticle.CarryGroup"/>.</summary>
    [FieldOffset(0xE80)] public fixed float CarryGroupWeights[64];

    /// <summary>The per-fps tuning sets blended for <see cref="ParameterFrameTime"/> (0x1408B7B90).</summary>
    [FieldOffset(0x17E4)] public fixed float LiveParameters[LiveParameterCount];

    /// <summary>Live tuning: overall weight of the root-rotation carry.</summary>
    [FieldOffset(0x1810)] public float CarryWeight;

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

    /// <summary>Indices of the particles at the top of each simulated chain, the ones the root-rotation carry starts from.</summary>
    [FieldOffset(0x3068)] public uint* RootIndexArray;

    [FieldOffset(0x3070)] public uint RootCount;

    /// <summary>Number of per-fps tuning sets authored for this character.</summary>
    [FieldOffset(0x33C0)] public uint ParameterSetCount;

    /// <summary>1 / fps that the per-fps tuning sets are blended for.</summary>
    [FieldOffset(0x3400)] public float ParameterFrameTime;

    /// <summary>Calls the measured fps has been stable. The game re-blends the tuning sets after 10.</summary>
    [FieldOffset(0x3408)] public uint ParameterStableFrames;

    public readonly Span<BonamikParticle> Particles => ParticleArray is null ? [] : new(ParticleArray, (int)ParticleCount);

    public readonly ReadOnlySpan<uint> RootIndices => RootIndexArray is null ? [] : new(RootIndexArray, (int)RootCount);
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

/// <summary>
/// One simulated bone. Before each solver call the game writes the bone's animated pose into the
/// output fields; the solver replaces it with its result, in model space, and the bone writer reads it from there.
/// </summary>
[StructLayout(LayoutKind.Explicit, Size = 0x3A0)]
public unsafe struct BonamikParticle
{
    public const int MaxChildren = 7;

    /// <summary>
    /// Animated pose of the previous and the last solver call; within a call, of the previous call and this one.
    /// Every call, including dt = 0, shifts it (0x1408B8E94), and a step reads it to carry the cloth with its root.
    /// </summary>
    [FieldOffset(0x110)] public BonamikInputHistory InputHistory;

    [FieldOffset(0x110)] public Quaternion PreviousInputRotation;

    [FieldOffset(0x140)] public Quaternion InputRotation;

    /// <summary>The pose the bone writer reads. Before each call the game writes the animated pose here.</summary>
    [FieldOffset(0x200)] public BonamikTransform Output;

    [FieldOffset(0x200)] public Quaternion OutputRotation;

    [FieldOffset(0x210)] public Vector3 OutputPosition;

    [FieldOffset(0x244)] public uint ChildCount;

    /// <summary>Links to the particles hanging from this one; each link holds the child at + 8.</summary>
    [FieldOffset(0x248)] public fixed ulong ChildLinks[MaxChildren];

    /// <summary>Per-particle factor of the root-rotation carry.</summary>
    [FieldOffset(0x2B8)] public float CarryScale;

    /// <summary>Index into <see cref="BonamikSolver.CarryGroupWeights"/>.</summary>
    [FieldOffset(0x318)] public uint CarryGroup;

    /// <summary>Zero for the particles the root-rotation carry moves.</summary>
    [FieldOffset(0x382)] public byte Kind;

    [FieldOffset(0x386)] private readonly byte _hasOutput;

    /// <summary>Set when the solver wrote a pose for the bone writer this call.</summary>
    public readonly bool HasOutput => _hasOutput != 0;
}

/// <summary>A bone pose as the solver stores it: rotation, position and scale, 16 bytes each.</summary>
[StructLayout(LayoutKind.Explicit, Size = 0x30)]
public struct BonamikTransform
{
    [FieldOffset(0x00)] public Quaternion Rotation;

    [FieldOffset(0x10)] public Vector3 Position;

    [FieldOffset(0x20)] public Vector4 Scale;
}

/// <summary>A particle's animated pose of the previous solver call and of the last one.</summary>
[StructLayout(LayoutKind.Sequential, Size = 0x60)]
public struct BonamikInputHistory
{
    public BonamikTransform Previous;

    public BonamikTransform Current;
}
