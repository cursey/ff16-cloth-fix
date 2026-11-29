using System.Runtime.InteropServices;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Keeps the solver's view of the animation what it would be if every call were a step.
/// </summary>
/// <remarks>
/// <para>
/// Before each call the game writes the animated pose into the particle outputs, and every solver
/// call, even one with dt = 0, shifts it into the particle's input history. A step carries the cloth
/// along with its root's rotation since the previous call. With fixed stepping most calls are dt = 0,
/// so the step would see only the last frame's rotation; undoing the shift after those calls makes it
/// see the rotation since the last step, as the game does when every call is a step.
/// </para>
/// <para>
/// When one call takes several steps, the solver's own output from the first step would be shifted
/// in as the animation for the next; the animated pose is put back before each further step.
/// </para>
/// <para>
/// Only particles bound to a bone get the animated pose written; the others still hold the output
/// of the last call. <see cref="IsAnimatedByGame"/> tells them apart.
/// </para>
/// </remarks>
public sealed class AnimationInput
{
    private BonamikTransform[] _animated = [];
    private BonamikInputHistory[] _history = [];
    private BonamikTransform[] _lastOutput = [];
    private bool[] _animatedByGame = [];
    private bool _hasLastOutput;

    /// <summary>The animated pose the game handed the solver for this call, saved by <see cref="Save"/>.</summary>
    public ReadOnlySpan<BonamikTransform> Animated => _animated;

    /// <summary>
    /// Whether the game has written an animated pose for particle <paramref name="index"/>: once its
    /// output before a call differed from what the last call left there.
    /// </summary>
    public bool IsAnimatedByGame(int index) => _animatedByGame[index];

    /// <summary>How many particles <see cref="IsAnimatedByGame"/>, for logs.</summary>
    public int AnimatedByGameCount => _animatedByGame.Count(animated => animated);

    /// <summary>Saves the animated pose and the input history, before the solver runs.</summary>
    /// <returns>How many particles this call first showed to be animated by the game.</returns>
    public int Save(ReadOnlySpan<BonamikParticle> particles)
    {
        var latched = 0;
        if (particles.Length != _animated.Length)
        {
            _animated = new BonamikTransform[particles.Length];
            _history = new BonamikInputHistory[particles.Length];
            _lastOutput = new BonamikTransform[particles.Length];
            _animatedByGame = new bool[particles.Length];
            _hasLastOutput = false;
        }

        for (var i = 0; i < particles.Length; i++)
        {
            ref readonly var particle = ref particles[i];
            _animated[i] = particle.Output;
            _history[i] = particle.InputHistory;
            if (_hasLastOutput && !_animatedByGame[i] && !BitwiseEquals(particle.Output, _lastOutput[i]))
            {
                _animatedByGame[i] = true;
                latched++;
            }
        }

        return latched;
    }

    /// <summary>Records the output the call leaves for the bone writer, after any blending.</summary>
    public void SaveOutput(ReadOnlySpan<BonamikParticle> particles)
    {
        if (particles.Length != _lastOutput.Length)
            return;

        for (var i = 0; i < particles.Length; i++)
            _lastOutput[i] = particles[i].Output;
        _hasLastOutput = true;
    }

    /// <summary>Undoes the input history shift of a call that didn't step.</summary>
    public void RestoreHistory(Span<BonamikParticle> particles)
    {
        if (particles.Length != _history.Length)
            return;

        for (var i = 0; i < particles.Length; i++)
            particles[i].InputHistory = _history[i];
    }

    /// <summary>Hands the solver this call's animated pose again, for a further step in the same call.</summary>
    public void RestoreAnimated(Span<BonamikParticle> particles)
    {
        if (particles.Length != _animated.Length)
            return;

        for (var i = 0; i < particles.Length; i++)
            particles[i].Output = _animated[i];
    }

    private static bool BitwiseEquals(in BonamikTransform a, in BonamikTransform b) =>
        MemoryMarshal.AsBytes(new ReadOnlySpan<BonamikTransform>(in a))
            .SequenceEqual(MemoryMarshal.AsBytes(new ReadOnlySpan<BonamikTransform>(in b)));
}
