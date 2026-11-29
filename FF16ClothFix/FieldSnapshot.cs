using System.Collections.Concurrent;
using System.Globalization;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Logs the game's timing and tuning fields of the larger solvers once, from the hook thread, after
/// a snapshot is requested. Requested when the fix is switched off and on, so the log shows what the
/// mod left in the solvers and what the game's own code put back.
/// </summary>
public sealed unsafe class FieldSnapshot(Action<string> log)
{
    /// <summary>Only solvers with at least this many particles (main characters) are logged.</summary>
    private const uint MinParticles = 100;

    /// <summary>A solver not called this long after the request isn't logged. Long, since the game may stay paused while the config is edited.</summary>
    private static readonly TimeSpan RequestLifetime = TimeSpan.FromSeconds(30);

    private readonly ConcurrentDictionary<nint, byte> _taken = new();
    private Request? _request;

    /// <summary>Whether a requested snapshot may still be logging, so callers can skip gathering its inputs otherwise.</summary>
    public bool IsPending => Volatile.Read(ref _request) is not null;

    public void Take(string label)
    {
        _taken.Clear();
        Volatile.Write(ref _request, new Request(label, Environment.TickCount64 + (long)RequestLifetime.TotalMilliseconds));
    }

    /// <summary>Logs the solver's fields if a snapshot is due and it hasn't been logged for it yet.</summary>
    /// <param name="state">The mod's fixed-rate state for the solver, if it has any.</param>
    public void Capture(BonamikSolver* solver, SolverState? state)
    {
        var request = Volatile.Read(ref _request);
        if (request is null || solver->ParticleCount < MinParticles)
            return;

        if (Environment.TickCount64 > request.ExpiresTicks)
        {
            Interlocked.CompareExchange(ref _request, null, request);
            return;
        }

        if (!_taken.TryAdd((nint)solver, 0))
            return;

        var parameters = new string[BonamikSolver.LiveParameterCount];
        for (var i = 0; i < parameters.Length; i++)
            parameters[i] = solver->LiveParameters[i].ToString("G4", CultureInfo.InvariantCulture);

        var modState = state is null
            ? "no mod state"
            : $"mod: {state.Updates} updates, accumulator {state.Accumulator * 1e3f:F2} ms, " +
              $"call interval {state.CallInterval * 1e3f:F2} ms, blending {state.Blending}";

        log($"snapshot {request.Label} {(nint)solver:X} ({solver->ParticleCount} particles): " +
            $"reference dt {solver->ReferenceTimestep * 1e3f:F3} ms, smoothed dt {solver->SmoothedFrameTime * 1e3f:F3} ms, " +
            $"smoothing {solver->FrameTimeSmoothing:G4}, bucket stable {solver->BucketStableFrames}, " +
            $"tuning for {1f / solver->ParameterFrameTime:F1} fps of {solver->ParameterSetCount} sets (stable {solver->ParameterStableFrames}), " +
            $"carry weight {solver->CarryWeight:G4}, flags {solver->ResetFlags}, {modState}; " +
            $"live tuning [{string.Join(' ', parameters)}]");
    }

    private sealed record Request(string Label, long ExpiresTicks);
}
