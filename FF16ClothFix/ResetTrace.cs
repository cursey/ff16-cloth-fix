using System.Collections.Concurrent;
using System.Numerics;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>What one hooked solver call did, for <see cref="ResetTrace"/>.</summary>
/// <param name="FixedRate">Whether the mod stepped the solver; otherwise the game's own timing ran.</param>
/// <param name="Steps">Fixed steps taken (with the game's timing: 1 if it simulated, else 0).</param>
/// <param name="Blend">How far between the last two steps the pose was blended.</param>
public readonly record struct SolverUpdate(bool FixedRate, int Steps, float Blend, int Blended, int Animated)
{
    public static SolverUpdate GameTiming(float dt) => new(false, dt > 1e-8f ? 1 : 0, 0f, 0, 0);
}

/// <summary>
/// Debug log of cloth resets, teleports and pose jumps, to see what the game does on a cutscene cut
/// and how fixed stepping changes it. Logs a line for every call in a short window after an event.
/// </summary>
/// <remarks>Works the same with the fix on or off, so vanilla can be compared from the same log.</remarks>
public sealed unsafe class ResetTrace(Action<string> log)
{
    /// <summary>Calls logged per solver after an event.</summary>
    private const int TraceWindow = 16;

    /// <summary>A gap between two calls of one solver longer than this counts as an event.</summary>
    private static readonly TimeSpan LongGap = TimeSpan.FromMilliseconds(100);

    /// <summary>A bone output moving further than this, in metres of model space, between two calls counts as an event.</summary>
    private const float BigJump = 0.1f;

    private readonly ConcurrentDictionary<nint, SolverTrace> _solvers = new();

    /// <summary>Records the solver's state before the game's solver runs.</summary>
    public CallStart Begin(BonamikSolver* solver, float dt) =>
        new(solver->ResetFlags, dt, Environment.TickCount64);

    /// <summary>Compares the solver's state after the call with before it, and logs if anything happened.</summary>
    public void End(BonamikSolver* solver, in CallStart start, in SolverUpdate update)
    {
        var trace = _solvers.GetOrAdd((nint)solver, static _ => new SolverTrace());
        trace.Calls++;

        var gap = trace.LastCallTicks == 0 ? TimeSpan.Zero : TimeSpan.FromMilliseconds(start.Ticks - trace.LastCallTicks);
        trace.LastCallTicks = start.Ticks;

        var flagsAfter = solver->ResetFlags;
        var requested = !start.Flags.Equals(trace.LastFlags); // changed by the game between calls
        var changed = !flagsAfter.Equals(start.Flags);
        trace.LastFlags = flagsAfter;

        var jump = trace.MeasureJump(solver->Particles);

        if (requested || changed || gap > LongGap || jump > BigJump)
            trace.WindowLeft = TraceWindow;

        if (trace.WindowLeft <= 0)
            return;

        trace.WindowLeft--;
        var rootMove = Vector3.Distance(solver->RootPosition, solver->PreviousRootPosition);
        var teleportDistance = MathF.Sqrt(Math.Max(solver->TeleportDistanceSquared, 0f));
        log($"reset trace {(nint)solver:X} #{trace.Calls}: dt {start.Dt * 1e3f:F1} ms, gap {gap.TotalMilliseconds:F0} ms, " +
            $"flags {start.Flags} -> {flagsAfter}, {(update.FixedRate ? "fixed" : "game")} steps {update.Steps}, " +
            $"blend {update.Blend:F2} ({update.Blended} blended, {update.Animated} animated), " +
            $"root move {rootMove:F3} m (teleport at {teleportDistance:F2} m), max bone jump {jump:F3} m");
    }

    /// <summary>Drops solvers not updated since <paramref name="staleBefore"/> (<see cref="Environment.TickCount64"/>).</summary>
    public void Prune(long staleBefore)
    {
        foreach (var (solver, trace) in _solvers)
        {
            if (trace.LastCallTicks < staleBefore)
                _solvers.TryRemove(solver, out _);
        }
    }

    public void Clear() => _solvers.Clear();

    public readonly record struct CallStart(BonamikResetFlags Flags, float Dt, long Ticks);

    private sealed class SolverTrace
    {
        private Vector3[] _lastOutput = [];

        public long Calls { get; set; }

        public long LastCallTicks { get; set; }

        public BonamikResetFlags LastFlags { get; set; }

        public int WindowLeft { get; set; }

        /// <summary>The furthest any bone's output position moved since the last call, then remembers the new positions.</summary>
        public float MeasureJump(ReadOnlySpan<BonamikParticle> particles)
        {
            if (particles.Length != _lastOutput.Length)
            {
                _lastOutput = new Vector3[particles.Length];
                _lastOutput.AsSpan().Fill(new Vector3(float.NaN)); // no output seen yet
            }

            var jump = 0f;
            for (var i = 0; i < particles.Length; i++)
            {
                ref readonly var particle = ref particles[i];
                if (!particle.HasOutput)
                    continue;

                ref var last = ref _lastOutput[i];
                if (!float.IsNaN(last.X))
                    jump = Math.Max(jump, Vector3.Distance(particle.OutputPosition, last));
                last = particle.OutputPosition;
            }

            return jump;
        }
    }
}
