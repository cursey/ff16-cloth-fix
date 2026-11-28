namespace FF16ClothFix;

/// <summary>
/// Fixed-rate stepping state for one solver. The game updates each solver from one thread at a time.
/// </summary>
public sealed class SolverState
{
    /// <summary>Real time not yet simulated, in seconds. Negative when a step was taken a little early.</summary>
    public float Accumulator { get; set; }

    /// <summary>Smoothed time between the game's updates of this solver, in seconds.</summary>
    public float CallInterval { get; set; }

    public PoseHistory Poses { get; } = new();

    public AnimationInput Animation { get; } = new();

    /// <summary><see cref="Environment.TickCount64"/> of the last update, for pruning destroyed solvers.</summary>
    public long LastUpdateTicks { get; set; }
}
