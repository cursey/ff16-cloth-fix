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

    private StepPose _previous = new(0);
    private StepPose _current = new(0);
    private bool[] _animated = [];
    private int[] _chainRoots = [];
    private int _captures;

    /// <summary>
    /// Records the pose the solver just stepped to.
    /// </summary>
    /// <param name="chainRoots">Each particle's chain root, from <see cref="ParticleTree.FindChainRoots"/>; -1 keeps it in model space.</param>
    /// <param name="input">The animated pose the solver was given for this step.</param>
    public void Capture(ReadOnlySpan<BonamikParticle> particles, int[] chainRoots, AnimationInput input)
    {
        var animated = input.Animated;
        if (particles.IsEmpty || particles.Length > MaxParticles ||
            chainRoots.Length != particles.Length || animated.Length != particles.Length)
            return;

        if (particles.Length != _current.Length || !ReferenceEquals(chainRoots, _chainRoots))
            Reset(chainRoots);

        (_previous, _current) = (_current, _previous);
        for (var i = 0; i < particles.Length; i++)
        {
            var output = ParticlePose.Of(particles[i]);
            _current.Output[i] = output;
            _current.Kinematic[i] = output.BitwiseEquals(ParticlePose.Of(animated[i]));

            var frame = AnchorFrame(i, input);
            _current.Anchored[i] = frame is not null;
            _current.Local[i] = frame?.ToLocal(output) ?? output;
        }

        _captures = Math.Min(_captures + 1, 2);
    }

    /// <summary>
    /// Replaces the simulated particles' output with the pose <paramref name="alpha"/> of the
    /// way from the second-to-last step to the last one, placed on the current animation.
    /// </summary>
    /// <param name="input">The animated pose the solver was given for this call.</param>
    /// <param name="stepped">Whether the solver stepped this frame. Only frames without a step show which particles are animated.</param>
    /// <returns>How many particles were blended, how many were left to or put on animation, and how many of the blended ones followed a chain root.</returns>
    public (int Blended, int Animated, int Anchored) Blend(Span<BonamikParticle> particles, AnimationInput input, float alpha, bool stepped)
    {
        var animated = input.Animated;
        if (_captures < 2 || particles.Length != _current.Length || animated.Length != particles.Length)
            return default;

        var (blended, animatedCount, anchored) = (0, 0, 0);
        for (var i = 0; i < particles.Length; i++)
        {
            ref var particle = ref particles[i];
            if (!particle.HasOutput)
                continue;

            if (!stepped)
                _animated[i] = !ParticlePose.Of(particle).BitwiseEquals(_current.Output[i]);

            if (_animated[i])
            {
                animatedCount++;
                continue;
            }

            // The solver pinned it to its animation at the last step: between steps it follows the animation, as it would in the game.
            if (_current.Kinematic[i])
            {
                particle.OutputRotation = animated[i].Rotation;
                particle.OutputPosition = animated[i].Position;
                animatedCount++;
                continue;
            }

            var frame = _previous.Anchored[i] && _current.Anchored[i] ? AnchorFrame(i, input) : null;
            var pose = frame is { } root
                ? root.ToModel(ParticlePose.Lerp(_previous.Local[i], _current.Local[i], alpha))
                : ParticlePose.Lerp(_previous.Output[i], _current.Output[i], alpha);

            particle.OutputPosition = pose.Position;
            if (!float.IsNaN(pose.Rotation.W)) // a degenerate (zero) rotation blends to NaN, so it keeps the solver's
                particle.OutputRotation = pose.Rotation;

            blended++;
            if (frame is not null)
                anchored++;
        }

        return (blended, animatedCount, anchored);
    }

    /// <summary>Forgets the captured steps, so blending starts again from the next two.</summary>
    public void Clear() => _captures = 0;

    /// <summary>
    /// The frame particle <paramref name="index"/> is stored in: the animated pose of its chain root, when
    /// the game animates that root, or null for model space.
    /// </summary>
    private Frame? AnchorFrame(int index, AnimationInput input)
    {
        var root = _chainRoots[index];
        return root >= 0 && input.IsAnimatedByGame(root) ? Frame.Of(input.Animated[root]) : null;
    }

    private void Reset(int[] chainRoots)
    {
        _previous = new StepPose(chainRoots.Length);
        _current = new StepPose(chainRoots.Length);
        _animated = new bool[chainRoots.Length];
        _chainRoots = chainRoots;
        _captures = 0;
    }

    /// <summary>The particles' pose after one step.</summary>
    private sealed class StepPose(int count)
    {
        public int Length => Output.Length;

        /// <summary>The solver's output, in model space.</summary>
        public ParticlePose[] Output { get; } = new ParticlePose[count];

        /// <summary>The output relative to the chain root's animated pose where <see cref="Anchored"/>, else in model space.</summary>
        public ParticlePose[] Local { get; } = new ParticlePose[count];

        public bool[] Anchored { get; } = new bool[count];

        /// <summary>Whether the solver output exactly the animated pose.</summary>
        public bool[] Kinematic { get; } = new bool[count];
    }

    /// <summary>A rigid frame a pose is stored relative to.</summary>
    private readonly record struct Frame(Quaternion Rotation, Vector3 Position)
    {
        /// <summary>The frame of an animated pose, or null when its rotation isn't a usable unit quaternion.</summary>
        public static Frame? Of(in BonamikTransform transform)
        {
            var length = transform.Rotation.Length();
            return length is > 0.5f and < 2f && float.IsFinite(transform.Position.X + transform.Position.Y + transform.Position.Z)
                ? new Frame(Quaternion.Normalize(transform.Rotation), transform.Position)
                : null;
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

    public static ParticlePose Of(in BonamikTransform transform) => new(transform.Rotation, transform.Position);

    /// <summary>Position lerp and rotation nlerp along the short arc.</summary>
    public static ParticlePose Lerp(in ParticlePose from, in ParticlePose to, float alpha) =>
        new(Quaternion.Lerp(from.Rotation, to.Rotation, alpha), Vector3.Lerp(from.Position, to.Position, alpha));

    /// <summary>Exact comparison: the game re-outputs a held pose bit for bit, and float equality would treat NaN and -0 differently.</summary>
    public bool BitwiseEquals(in ParticlePose other) =>
        MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in this))
            .SequenceEqual(MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in other)));
}
