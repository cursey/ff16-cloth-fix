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
/// </remarks>
public sealed class AnimationInput
{
    private BonamikTransform[] _animated = [];
    private BonamikInputHistory[] _history = [];

    /// <summary>The animated pose the game handed the solver for this call, saved by <see cref="Save"/>.</summary>
    public ReadOnlySpan<BonamikTransform> Animated => _animated;

    /// <summary>Saves the animated pose and the input history, before the solver runs.</summary>
    public void Save(ReadOnlySpan<BonamikParticle> particles)
    {
        if (particles.Length != _animated.Length)
        {
            _animated = new BonamikTransform[particles.Length];
            _history = new BonamikInputHistory[particles.Length];
        }

        for (var i = 0; i < particles.Length; i++)
        {
            ref readonly var particle = ref particles[i];
            _animated[i] = particle.Output;
            _history[i] = particle.InputHistory;
        }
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
}
