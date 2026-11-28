using System.Numerics;
using System.Runtime.InteropServices;

namespace ff16.clothfix.Bonamik;

/// <summary>
/// The fields of a Bonamik cloth solver (component sim + 0x7A0) that the fix reads or writes.
/// Offsets are for ffxvi.exe 1.03. See Questlog ff16-cloth-fix#bonamik-re-notes.
/// </summary>
[StructLayout(LayoutKind.Explicit)]
public unsafe struct BonamikSolver
{
    /// <summary>Exponential smoothing factor for the frame time. The game clamps it to [0.1, 1].</summary>
    [FieldOffset(0x8FC)] public float FrameTimeSmoothing;

    /// <summary>Frames the snapped fps bucket has been stable. After 10, the game ramps <see cref="ReferenceTimestep"/> toward the bucket.</summary>
    [FieldOffset(0x2AF4)] public uint BucketStableFrames;

    /// <summary>Smoothed frame time. The game floors it at 1/120 s.</summary>
    [FieldOffset(0x2AF8)] public float SmoothedFrameTime;

    /// <summary>The timestep the integrator advances by, whatever the real frame time was.</summary>
    [FieldOffset(0x2AFC)] public float ReferenceTimestep;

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

/// <summary>One simulated bone. The solver writes its output pose in model space; the bone writer reads it from here.</summary>
[StructLayout(LayoutKind.Explicit, Size = 0x3A0)]
public struct BonamikParticle
{
    [FieldOffset(0x200)] public Quaternion OutputRotation;

    [FieldOffset(0x210)] public Vector3 OutputPosition;

    [FieldOffset(0x386)] private byte _hasOutput;

    /// <summary>Set when the solver wrote a pose for the bone writer this call.</summary>
    public readonly bool HasOutput => _hasOutput != 0;
}
