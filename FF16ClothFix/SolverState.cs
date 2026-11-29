using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Fixed-rate stepping state for one solver. The game updates each solver from one thread at a time.
/// </summary>
public sealed unsafe class SolverState
{
    private int[] _chainRoots = [];
    private nint _chainRootsParticles;

    /// <summary>Real time not yet simulated, in seconds. Negative when a step was taken a little early.</summary>
    public float Accumulator { get; set; }

    /// <summary>Smoothed time between the game's updates of this solver, in seconds.</summary>
    public float CallInterval { get; set; }

    /// <summary>Whether the game updates this solver often enough for blending between steps to pay off.</summary>
    public bool Blending { get; set; } = true;

    public PoseHistory Poses { get; } = new();

    public AnimationInput Animation { get; } = new();

    public OutputJitter Jitter { get; } = new();

    /// <summary>Updates since this state was created.</summary>
    public long Updates { get; set; }

    /// <summary>The frame time of the last update, in seconds.</summary>
    public float LastFrameTime { get; set; }

    /// <summary><see cref="Environment.TickCount64"/> of the last update, for pruning destroyed solvers.</summary>
    public long LastUpdateTicks { get; set; }

    /// <summary>Each particle's chain root (<see cref="ParticleTree.FindChainRoots"/>), found again when the particles move.</summary>
    public int[] ChainRoots(BonamikSolver* solver)
    {
        if ((nint)solver->ParticleArray != _chainRootsParticles || solver->ParticleCount != _chainRoots.Length)
        {
            _chainRoots = ParticleTree.FindChainRoots(solver);
            _chainRootsParticles = (nint)solver->ParticleArray;
        }

        return _chainRoots;
    }

    public void ForgetChainRoots() => _chainRootsParticles = 0;
}
