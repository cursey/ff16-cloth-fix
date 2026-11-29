using System.Collections.Concurrent;
using System.Globalization;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Logs the game's timing and tuning fields of the main characters' solvers around a switch of the
/// fix, so the log shows what the mod left in the solvers, what the game's own code put back, and
/// what the mod keeps there once it has run again.
/// </summary>
/// <remarks>
/// Fields are read from the hook thread, on each solver's next call. The game may stay paused for
/// a long time while the config is edited, so requests wait for the solvers to be called again.
/// </remarks>
public sealed unsafe class FieldSnapshot(Action<string> log)
{
    /// <summary>Only solvers with at least this many particles (main characters) are logged.</summary>
    public const int MinParticles = 100;

    /// <summary>A solver's fields are logged again once the mod has updated it this many times after being switched on.</summary>
    public const int SettledUpdates = 300;

    /// <summary>A request lapses for solvers not called within this long of the first main solver call after it.</summary>
    private static readonly TimeSpan CaptureWindow = TimeSpan.FromSeconds(2);

    /// <summary>The settled snapshot lapses for solvers that haven't settled this long after the switch.</summary>
    private static readonly TimeSpan SettledLifetime = TimeSpan.FromMinutes(5);

    private readonly ConcurrentDictionary<nint, byte> _taken = new();
    private readonly ConcurrentDictionary<nint, byte> _settledTaken = new();
    private Request? _request;
    private long _settledUntilTicks;

    /// <summary>Whether a requested snapshot may still be logging, so callers can skip gathering its inputs otherwise.</summary>
    public bool IsPending => Volatile.Read(ref _request) is not null;

    /// <summary>Requests one snapshot of each main solver on its next call.</summary>
    /// <param name="awaitSettled">Also log each solver again once the mod has run it for a while.</param>
    public void Take(string label, bool awaitSettled)
    {
        _taken.Clear();
        _settledTaken.Clear();
        Volatile.Write(ref _settledUntilTicks, awaitSettled ? Environment.TickCount64 + (long)SettledLifetime.TotalMilliseconds : 0);
        Volatile.Write(ref _request, new Request(label));
    }

    /// <summary>Logs the mod's own state of the main solvers, from any thread, before it is thrown away.</summary>
    public void LogModState(string label, IEnumerable<KeyValuePair<nint, SolverState>> solvers)
    {
        foreach (var (solver, state) in solvers)
        {
            if (state.Animation.Animated.Length >= MinParticles)
                log($"snapshot {label} {solver:X} ({state.Animation.Animated.Length} particles): {Describe(state)}");
        }
    }

    /// <summary>Logs the solver's fields if a snapshot is due and it hasn't been logged for it yet.</summary>
    /// <param name="state">The mod's fixed-rate state for the solver, if it has any.</param>
    public void Capture(BonamikSolver* solver, SolverState? state)
    {
        var request = Volatile.Read(ref _request);
        if (request is null || solver->ParticleCount < MinParticles)
            return;

        var now = Environment.TickCount64;
        var first = Interlocked.CompareExchange(ref request.FirstCallTicks, now, 0);
        if (first != 0 && now - first > CaptureWindow.TotalMilliseconds)
        {
            Interlocked.CompareExchange(ref _request, null, request);
            return;
        }

        if (_taken.TryAdd((nint)solver, 0))
            Log(request.Label, solver, state);
    }

    /// <summary>Logs the solver's fields once, when its state reaches <see cref="SettledUpdates"/> soon after a switch on.</summary>
    public void CaptureSettled(BonamikSolver* solver, SolverState state)
    {
        if (solver->ParticleCount >= MinParticles && Environment.TickCount64 < Volatile.Read(ref _settledUntilTicks) &&
            _settledTaken.TryAdd((nint)solver, 0))
            Log("on, settled", solver, state);
    }

    private void Log(string label, BonamikSolver* solver, SolverState? state)
    {
        var parameters = new string[BonamikSolver.LiveParameterCount];
        for (var i = 0; i < parameters.Length; i++)
            parameters[i] = solver->LiveParameters[i].ToString("G4", CultureInfo.InvariantCulture);

        log($"snapshot {label} {(nint)solver:X} ({solver->ParticleCount} particles): " +
            $"reference dt {solver->ReferenceTimestep * 1e3f:F3} ms, smoothed dt {solver->SmoothedFrameTime * 1e3f:F3} ms, " +
            $"smoothing {solver->FrameTimeSmoothing:G4}, bucket stable {solver->BucketStableFrames}, " +
            $"tuning for {1f / solver->ParameterFrameTime:F1} fps of {solver->ParameterSetCount} sets (stable {solver->ParameterStableFrames}), " +
            $"carry weight {solver->CarryWeight:G4}, flags {solver->ResetFlags}, " +
            $"{(state is null ? "no mod state" : Describe(state))}; live tuning [{string.Join(' ', parameters)}]");
    }

    private static string Describe(SolverState state) =>
        $"mod: {state.Updates} updates, accumulator {state.Accumulator * 1e3f:F2} ms, call interval {state.CallInterval * 1e3f:F2} ms, " +
        $"blending {state.Blending}, {state.Animation.AnimatedByGameCount} particles animated by the game";

    private sealed class Request(string label)
    {
        public string Label { get; } = label;

        /// <summary><see cref="Environment.TickCount64"/> of the first main solver call after the request, or 0.</summary>
        public long FirstCallTicks;
    }
}
