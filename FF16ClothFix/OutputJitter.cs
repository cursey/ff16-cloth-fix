using System.Numerics;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Measures twitching for the stats line: how often a bone's output turns back on the way it moved
/// the call before. Smooth swinging turns back a couple of times a second; twitching every few frames.
/// </summary>
public sealed class OutputJitter
{
    /// <summary>Moves shorter than this, in metres of model space, are ignored.</summary>
    private const float MinMove = 1e-4f;

    private Vector3[] _lastPosition = [];
    private Vector3[] _lastMove = [];

    /// <summary>Compares the call's output with the last call's.</summary>
    /// <returns>How many bones moved after moving the call before, and how many of them turned back by more than 90 degrees.</returns>
    public (int Moving, int Reversed) Measure(ReadOnlySpan<BonamikParticle> particles)
    {
        if (particles.Length != _lastPosition.Length)
        {
            _lastPosition = new Vector3[particles.Length];
            _lastPosition.AsSpan().Fill(new Vector3(float.NaN)); // no output seen yet
            _lastMove = new Vector3[particles.Length];
        }

        var (moving, reversed) = (0, 0);
        for (var i = 0; i < particles.Length; i++)
        {
            ref readonly var particle = ref particles[i];
            if (!particle.HasOutput)
                continue;

            var position = particle.OutputPosition;
            var move = float.IsNaN(_lastPosition[i].X) ? Vector3.Zero : position - _lastPosition[i];
            _lastPosition[i] = position;

            if (move.LengthSquared() < MinMove * MinMove)
                continue;

            if (_lastMove[i] != Vector3.Zero)
            {
                moving++;
                if (Vector3.Dot(move, _lastMove[i]) < 0f)
                    reversed++;
            }

            _lastMove[i] = move;
        }

        return (moving, reversed);
    }
}
