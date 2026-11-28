using System.Numerics;
using System.Runtime.InteropServices;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// The output pose of a solver's particles after its last two fixed steps, used to render
/// the cloth between steps.
/// </summary>
/// <remarks>
/// <para>
/// Between steps the solver re-outputs the pose of its last step. A particle whose output
/// still matches that snapshot is simulated and gets blended; one whose output changed is
/// driven by animation and is left alone.
/// </para>
/// <para>
/// Simulated poses are stored relative to the animated pose of their chain's root and put back
/// on the root's current animated pose, so between steps the cloth moves with the body part it
/// hangs from and only its own swing is up to a step behind.
/// </para>
/// </remarks>
public sealed class PoseHistory
{
    private const int MaxParticles = 65536;

    private ParticlePose[] _output = [];
    private ParticlePose[] _previous = [];
    private ParticlePose[] _current = [];
    private bool[] _animated = [];
    private int[] _chainRoots = [];
    private int _captures;

    /// <summary>
    /// Records the pose the solver just stepped to.
    /// </summary>
    /// <param name="chainRoots">Each particle's chain root, from <see cref="ParticleTree.FindChainRoots"/>; -1 keeps it in model space.</param>
    /// <param name="animated">The animated pose the solver was given for this step.</param>
    public void Capture(ReadOnlySpan<BonamikParticle> particles, int[] chainRoots, ReadOnlySpan<BonamikTransform> animated)
    {
        if (particles.IsEmpty || particles.Length > MaxParticles ||
            chainRoots.Length != particles.Length || animated.Length != particles.Length)
            return;

        if (particles.Length != _output.Length || !ReferenceEquals(chainRoots, _chainRoots))
            Reset(chainRoots);

        (_previous, _current) = (_current, _previous);
        for (var i = 0; i < particles.Length; i++)
        {
            var output = ParticlePose.Of(particles[i]);
            _output[i] = output;
            _current[i] = AnchorFrame(i, animated).ToLocal(output);
        }

        _captures = Math.Min(_captures + 1, 2);
    }

    /// <summary>
    /// Replaces the simulated particles' output with the pose <paramref name="alpha"/> of the
    /// way from the second-to-last step to the last one, placed on the current animation.
    /// </summary>
    /// <param name="animated">The animated pose the solver was given for this call.</param>
    /// <param name="stepped">Whether the solver stepped this frame. Only frames without a step show which particles are animated.</param>
    /// <returns>How many particles were blended, how many were left to animation, and how many of the blended ones followed a chain root.</returns>
    public (int Blended, int Animated, int Anchored) Blend(
        Span<BonamikParticle> particles, ReadOnlySpan<BonamikTransform> animated, float alpha, bool stepped)
    {
        if (_captures < 2 || particles.Length != _output.Length || animated.Length != particles.Length)
            return default;

        var (blended, animatedCount, anchored) = (0, 0, 0);
        for (var i = 0; i < particles.Length; i++)
        {
            ref var particle = ref particles[i];
            if (!particle.HasOutput)
                continue;

            if (!stepped)
                _animated[i] = !ParticlePose.Of(particle).BitwiseEquals(_output[i]);

            if (_animated[i])
            {
                animatedCount++;
                continue;
            }

            var frame = AnchorFrame(i, animated);
            var pose = frame.ToModel(ParticlePose.Lerp(_previous[i], _current[i], alpha));

            particle.OutputPosition = pose.Position;
            if (!float.IsNaN(pose.Rotation.W)) // a degenerate (zero) rotation blends to NaN, so it keeps the solver's
                particle.OutputRotation = pose.Rotation;

            blended++;
            if (!frame.IsIdentity)
                anchored++;
        }

        return (blended, animatedCount, anchored);
    }

    /// <summary>Forgets the captured steps, so blending starts again from the next two.</summary>
    public void Clear() => _captures = 0;

    /// <summary>The frame particle <paramref name="index"/> is stored in: its chain root's animated pose, or model space.</summary>
    private Frame AnchorFrame(int index, ReadOnlySpan<BonamikTransform> animated)
    {
        var root = _chainRoots[index];
        return root >= 0 ? Frame.Of(animated[root]) : Frame.Identity;
    }

    private void Reset(int[] chainRoots)
    {
        var count = chainRoots.Length;
        _output = new ParticlePose[count];
        _previous = new ParticlePose[count];
        _current = new ParticlePose[count];
        _animated = new bool[count];
        _chainRoots = chainRoots;
        _captures = 0;
    }

    /// <summary>A rigid frame a pose is stored relative to.</summary>
    private readonly record struct Frame(Quaternion Rotation, Vector3 Position)
    {
        public static Frame Identity => new(Quaternion.Identity, Vector3.Zero);

        public bool IsIdentity => this == Identity;

        /// <summary>The frame of an animated pose, or model space when its rotation isn't a usable unit quaternion.</summary>
        public static Frame Of(in BonamikTransform transform)
        {
            var length = transform.Rotation.Length();
            return length is > 0.5f and < 2f && float.IsFinite(transform.Position.X + transform.Position.Y + transform.Position.Z)
                ? new Frame(Quaternion.Normalize(transform.Rotation), transform.Position)
                : Identity;
        }

        public ParticlePose ToLocal(in ParticlePose pose)
        {
            var inverse = Quaternion.Conjugate(Rotation);
            return new ParticlePose(inverse * pose.Rotation, Vector3.Transform(pose.Position - Position, inverse));
        }

        public ParticlePose ToModel(in ParticlePose pose) =>
            new(Rotation * pose.Rotation, Position + Vector3.Transform(pose.Position, Rotation));
    }
}

/// <summary>A particle's output pose: the 16-byte rotation and the xyz of the position.</summary>
[StructLayout(LayoutKind.Sequential, Pack = 1)]
public readonly record struct ParticlePose(Quaternion Rotation, Vector3 Position)
{
    public static ParticlePose Of(in BonamikParticle particle) => new(particle.OutputRotation, particle.OutputPosition);

    /// <summary>Position lerp and rotation nlerp along the short arc.</summary>
    public static ParticlePose Lerp(in ParticlePose from, in ParticlePose to, float alpha) =>
        new(Quaternion.Lerp(from.Rotation, to.Rotation, alpha), Vector3.Lerp(from.Position, to.Position, alpha));

    /// <summary>Exact comparison: the game re-outputs a held pose bit for bit, and float equality would treat NaN and -0 differently.</summary>
    public bool BitwiseEquals(in ParticlePose other) =>
        MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in this))
            .SequenceEqual(MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in other)));
}
