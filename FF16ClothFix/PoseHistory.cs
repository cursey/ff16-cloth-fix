using System.Numerics;
using System.Runtime.InteropServices;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// The output pose of a solver's particles after its last two fixed steps, used to render
/// the cloth between steps.
/// </summary>
/// <remarks>
/// Between steps the solver re-outputs the pose of its last step. A particle whose output
/// still matches that snapshot is simulated and gets blended; one whose output changed is
/// driven by animation and is left alone.
/// </remarks>
public sealed class PoseHistory
{
    private const int MaxParticles = 65536;

    private ParticlePose[] _previous = [];
    private ParticlePose[] _current = [];
    private bool[] _animated = [];
    private int _captures;

    /// <summary>Records the pose the solver just stepped to.</summary>
    public void Capture(ReadOnlySpan<BonamikParticle> particles)
    {
        if (particles.IsEmpty || particles.Length > MaxParticles)
            return;

        if (particles.Length != _current.Length)
            Reset(particles.Length);

        (_previous, _current) = (_current, _previous);
        for (var i = 0; i < particles.Length; i++)
            _current[i] = ParticlePose.Of(particles[i]);

        _captures = Math.Min(_captures + 1, 2);
    }

    /// <summary>
    /// Replaces the simulated particles' output with the pose <paramref name="alpha"/> of the
    /// way from the second-to-last step to the last one.
    /// </summary>
    /// <param name="stepped">Whether the solver stepped this frame. Only frames without a step show which particles are animated.</param>
    /// <returns>How many particles were blended and how many were left to animation.</returns>
    public (int Blended, int Animated) Blend(Span<BonamikParticle> particles, float alpha, bool stepped)
    {
        if (_captures < 2 || particles.Length != _current.Length)
            return default;

        var (blended, animated) = (0, 0);
        for (var i = 0; i < particles.Length; i++)
        {
            ref var particle = ref particles[i];
            if (!particle.HasOutput)
                continue;

            if (!stepped)
                _animated[i] = !ParticlePose.Of(particle).BitwiseEquals(_current[i]);

            if (_animated[i])
            {
                animated++;
                continue;
            }

            ref readonly var from = ref _previous[i];
            ref readonly var to = ref _current[i];
            particle.OutputPosition = Vector3.Lerp(from.Position, to.Position, alpha);

            // Normalized and along the short arc. A degenerate (zero) rotation would blend to NaN, so it keeps the solver's.
            var rotation = Quaternion.Lerp(from.Rotation, to.Rotation, alpha);
            if (!float.IsNaN(rotation.W))
                particle.OutputRotation = rotation;

            blended++;
        }

        return (blended, animated);
    }

    /// <summary>Forgets the captured steps, so blending starts again from the next two.</summary>
    public void Clear() => _captures = 0;

    private void Reset(int count)
    {
        _previous = new ParticlePose[count];
        _current = new ParticlePose[count];
        _animated = new bool[count];
        _captures = 0;
    }
}

/// <summary>A particle's output pose: the 16-byte rotation and the xyz of the position.</summary>
[StructLayout(LayoutKind.Sequential, Pack = 1)]
public readonly record struct ParticlePose(Quaternion Rotation, Vector3 Position)
{
    public static ParticlePose Of(in BonamikParticle particle) => new(particle.OutputRotation, particle.OutputPosition);

    /// <summary>Exact comparison: the game re-outputs a held pose bit for bit, and float equality would treat NaN and -0 differently.</summary>
    public bool BitwiseEquals(in ParticlePose other) =>
        MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in this))
            .SequenceEqual(MemoryMarshal.AsBytes(new ReadOnlySpan<ParticlePose>(in other)));
}
