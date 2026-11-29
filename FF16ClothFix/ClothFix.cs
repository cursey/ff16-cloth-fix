using System.Collections.Concurrent;
using FF16ClothFix.Bonamik;
using Reloaded.Hooks.Definitions;

namespace FF16ClothFix;

/// <summary>
/// Makes Bonamik cloth frame-rate independent.
/// </summary>
/// <remarks>
/// <para>
/// The game advances cloth by a reference timestep snapped to 20/30/40/50/60 fps, so above
/// 60 fps every frame advances 1/60 s and cloth runs several times too fast. The solver also
/// does a fixed amount of constraint work per update and is tuned for 30 updates a second, so
/// even a correct timestep looks stiff at high frame rates.
/// </para>
/// <para>
/// The fix runs each solver in fixed steps (1/30 s by default) from accumulated real time,
/// blends the output pose between the last two steps, and feeds the step it actually took to
/// the reference timestep instead of the fps bucket.
/// </para>
/// </remarks>
public sealed unsafe class ClothFix : IDisposable
{
    /// <summary>A solver not updated for this long is assumed destroyed and its state dropped.</summary>
    private static readonly TimeSpan StaleSolverAge = TimeSpan.FromSeconds(5);

    /// <summary>
    /// Blending only pays off when the game updates a solver more often than it steps; at about one
    /// update per step (30 fps cutscenes, characters updated at a reduced rate) it only adds lag.
    /// A solver stops blending when its average update interval reaches this fraction of a step...
    /// </summary>
    private const float StopBlendingCallInterval = 0.95f;

    /// <summary>...and blends again once it drops below this one, so a frame rate near the boundary doesn't flip it back and forth.</summary>
    private const float ResumeBlendingCallInterval = 0.85f;

    /// <summary>Particles first seen animated by the game after this many updates of their solver are counted in the stats as late.</summary>
    private const int LateLatchUpdates = 30;

    /// <summary>Smoothing factor for each solver's average time between updates.</summary>
    private const float CallIntervalSmoothing = 0.1f;

    private readonly ConcurrentDictionary<nint, SolverState> _solvers = new();
    private readonly ClothStatistics _statistics = new();
    private readonly ResetTrace _resetTrace;
    private readonly LagTrace _lagTrace;
    private readonly FieldSnapshot _snapshot;
    private readonly Action<string> _log;
    private readonly Timer _housekeeping;

    private ClothSettings _settings;
    private IHook<BonamikFunctions.Solve>? _solveHook;
    private IHook<BonamikFunctions.UpdateTimestep>? _updateTimestepHook;
    private delegate* unmanaged<BonamikSolver*, void> _applyParameterRate;

    public ClothFix(ClothSettings settings, Action<string> log)
    {
        _log = log;
        _settings = settings;
        _resetTrace = new ResetTrace(log);
        _lagTrace = new LagTrace(log);
        _snapshot = new FieldSnapshot(log);
        _housekeeping = new Timer(_ => DoHousekeeping());
        ScheduleHousekeeping(settings);
    }

    /// <summary>The settings in effect. Replacing them restarts fixed-rate stepping from a clean state.</summary>
    public ClothSettings Settings
    {
        get => Volatile.Read(ref _settings);
        set
        {
            // Switching the fix off and on is known to cure some misbehaviour: log what each side leaves in the
            // solvers. Any change also throws away the mod's own state, so log that first.
            var previous = Settings;
            _snapshot.LogModState("before config change", _solvers);
            if (previous.Enabled != value.Enabled)
                _snapshot.Take(value.Enabled ? "on" : "off", awaitSettled: value.Enabled);

            Volatile.Write(ref _settings, value);
            _solvers.Clear();
            _lagTrace.Clear();
            ScheduleHousekeeping(value);
        }
    }

    // Each hook is stored before it is activated: the game may call it from another thread at once.

    public void HookSolve(IReloadedHooks hooks, nint address)
    {
        _solveHook = hooks.CreateHook<BonamikFunctions.Solve>(Solve, address);
        _solveHook.Activate();
    }

    public void HookUpdateTimestep(IReloadedHooks hooks, nint address)
    {
        _updateTimestepHook = hooks.CreateHook<BonamikFunctions.UpdateTimestep>(UpdateTimestep, address);
        _updateTimestepHook.Activate();
    }

    public void UseApplyParameterRate(nint address) =>
        _applyParameterRate = (delegate* unmanaged<BonamikSolver*, void>)address;

    /// <summary>Hands every solver back to the game's own code.</summary>
    public void Suspend()
    {
        _solveHook?.Disable();
        _updateTimestepHook?.Disable();
    }

    public void Resume()
    {
        _solvers.Clear();
        _solveHook?.Enable();
        _updateTimestepHook?.Enable();
    }

    public void Dispose() => _housekeeping.Dispose();

    /// <summary>Solver entry, called once per cloth update.</summary>
    private void Solve(BonamikSolver* solver, float dt, byte flag)
    {
        var settings = Settings;
        if (_snapshot.IsPending)
            _snapshot.Capture(solver, _solvers.GetValueOrDefault((nint)solver));

        if (!settings.TraceResets && !settings.TraceLag)
        {
            Update(solver, dt, flag, settings);
            return;
        }

        var start = _resetTrace.Begin(solver, dt);
        if (settings.TraceLag)
            _lagTrace.Begin(solver);

        var update = Update(solver, dt, flag, settings);

        if (settings.TraceResets)
            _resetTrace.End(solver, start, update);
        if (settings.TraceLag)
            _lagTrace.End(solver, dt, update);
    }

    /// <summary>
    /// Simulates whole fixed steps from the accumulated frame time. On frames with no step due
    /// the solver gets dt = 0, which only re-outputs its pose.
    /// </summary>
    private SolverUpdate Update(BonamikSolver* solver, float dt, byte flag, ClothSettings settings)
    {
        var solve = _solveHook!.OriginalFunction;

        var paused = !(dt > 1e-8f); // also NaN
        if (settings.UsesFixedRate && paused && _solvers.TryGetValue((nint)solver, out var pausedState))
            return Hold(solver, dt, flag, pausedState, settings);

        if (!settings.UsesFixedRate || paused)
        {
            if (settings.UsesFixedRate)
                _statistics.AddPausedCall(live: false);

            solve(solver, dt, flag);
            return SolverUpdate.GameTiming(dt);
        }

        var state = _solvers.GetOrAdd((nint)solver, static _ => new SolverState());
        state.LastUpdateTicks = Environment.TickCount64;
        _statistics.AddFrameTime(dt, state.LastFrameTime);
        state.LastFrameTime = dt;
        state.Updates++;
        if (state.Updates == FieldSnapshot.SettledUpdates)
            _snapshot.CaptureSettled(solver, state);

        var step = settings.FixedStep;
        state.Accumulator += dt;
        var interval = Math.Min(dt, 2f * step); // a hitch shouldn't stop blending for long
        state.CallInterval = state.CallInterval > 0f ? state.CallInterval + CallIntervalSmoothing * (interval - state.CallInterval) : interval;
        state.Blending = state.CallInterval < step * (state.Blending ? StopBlendingCallInterval : ResumeBlendingCallInterval);
        var smooth = settings.Interpolate && state.Blending;

        // Solvers the game updates only a few times a second still get all their time; only a hitch's backlog is dropped.
        var droppedTime = Math.Max(state.Accumulator - settings.MaxCatchUpTime, 0f);
        state.Accumulator -= droppedTime;

        // Updated about once per step, a solver takes the nearest whole number of steps, so jitter in the
        // update time doesn't alternate between calls with no step and calls with two.
        var steps = (int)(smooth ? state.Accumulator / step : MathF.Round(state.Accumulator / step));
        state.Accumulator -= steps * step;

        // The game requests resets on cutscene cuts and spawns, and only performs one on a call with a
        // real timestep. Step now, as the game would, so the reset isn't put off to the next step, and
        // restart blending and the step phase from it instead of blending from the pose before the cut.
        if (solver->ResetFlags.ResetPending != 0)
        {
            state.Poses.Clear();
            state.ForgetChainRoots(); // a respawn may rebuild the particle tree in place
            steps = Math.Max(steps, 1);
            droppedTime += state.Accumulator;
            state.Accumulator = 0f;
        }

        var latched = state.Animation.Save(solver->Particles);
        if (state.Updates > LateLatchUpdates)
            _statistics.AddLateLatches(latched);

        if (steps == 0)
        {
            solve(solver, 0f, flag);
            state.Animation.RestoreHistory(solver->Particles);
        }

        for (var i = 0; i < steps; i++)
        {
            if (i > 0)
                state.Animation.RestoreAnimated(solver->Particles);

            solve(solver, step, flag);
            if (settings.Interpolate)
                state.Poses.Capture(solver->Particles, state.ChainRoots(solver), state.Animation);
        }

        if (settings.TraceLag)
            _lagTrace.RecordSolverOutput(solver);

        var blend = smooth ? Math.Clamp(state.Accumulator / step, 0f, 1f) : 1f;
        var (blended, animated, anchored) = smooth
            ? state.Poses.Blend(solver->Particles, state.Animation, blend, stepped: steps > 0)
            : default;
        state.Animation.SaveOutput(solver->Particles);
        var (moving, reversed) = state.Jitter.Measure(solver->Particles);
        _statistics.AddJitter(moving, reversed);

        _statistics.AddUpdate(dt, droppedTime, steps, blended, animated, anchored);
        return new SolverUpdate(true, steps, blend, blended, animated);
    }

    /// <summary>
    /// Handles a call the game makes with no time to simulate, on a pause or hit-stop, like a call between
    /// steps: the input history shift is undone and the blended pose is shown again. Passed straight to the
    /// game, the call would shift the history and show the last step's pose, which the next update would
    /// take for the game's animation of every simulated particle.
    /// </summary>
    /// <remarks>
    /// The solver's time and update rate are left alone. A pending reset waits for the next real step, as in the
    /// game, which snaps the cloth to its animation meanwhile. The state isn't kept alive, so a pause longer than
    /// <see cref="StaleSolverAge"/> drops it and the frozen cloth shows the last step's pose from then on.
    /// </remarks>
    private SolverUpdate Hold(BonamikSolver* solver, float dt, byte flag, SolverState state, ClothSettings settings)
    {
        _statistics.AddPausedCall(live: true);

        var latched = state.Animation.Save(solver->Particles);
        if (state.Updates > LateLatchUpdates)
            _statistics.AddLateLatches(latched);

        _solveHook!.OriginalFunction(solver, dt, flag);
        state.Animation.RestoreHistory(solver->Particles);

        var smooth = settings.Interpolate && state.Blending && solver->ResetFlags.ResetPending == 0;
        var blend = smooth ? Math.Clamp(state.Accumulator / settings.FixedStep, 0f, 1f) : 1f;
        var (blended, animated, _) = smooth
            ? state.Poses.Blend(solver->Particles, state.Animation, blend, stepped: false)
            : default;
        state.Animation.SaveOutput(solver->Particles);
        var (moving, reversed) = state.Jitter.Measure(solver->Particles);
        _statistics.AddJitter(moving, reversed);

        return new SolverUpdate(true, 0, blend, blended, animated);
    }

    /// <summary>
    /// Timestep estimator: replaces the fps-bucket reference timestep with the real (with fixed
    /// stepping: the fixed) step, and optionally pins the per-fps tuning blend.
    /// </summary>
    private void UpdateTimestep(BonamikSolver* solver, float* dt, float* step, float* frameNorm, float* scaledDt)
    {
        var settings = Settings;
        float? timestep = settings.Enabled ? SmoothFrameTime(*solver, *dt, settings) : null;
        var forcedParameterFrameTime = settings.ParameterSetFps > 0f && _applyParameterRate is not null
            ? 1f / settings.ParameterSetFps
            : (float?)null;

        if (timestep is { } reference)
        {
            solver->ReferenceTimestep = reference * settings.TimeScale;
            solver->BucketStableFrames = 0; // keeps the game from ramping the reference toward its bucket
        }

        if (forcedParameterFrameTime is not null)
            solver->ParameterStableFrames = 0; // keeps the game from re-blending the tuning itself

        _updateTimestepHook!.OriginalFunction(solver, dt, step, frameNorm, scaledDt);

        if (forcedParameterFrameTime is { } parameterFrameTime &&
            solver->ParameterFrameTime != parameterFrameTime && solver->ParameterSetCount != 0)
        {
            solver->ParameterFrameTime = parameterFrameTime;
            _applyParameterRate(solver);
        }

        if (timestep is { } smoothed)
            solver->SmoothedFrameTime = smoothed; // carry our smoothing, without the game's 1/120 s floor, into the next call
    }

    /// <summary>The game's exponential frame-time smoothing, without its 1/120 s floor.</summary>
    private static float SmoothFrameTime(in BonamikSolver solver, float dt, ClothSettings settings)
    {
        var alpha = Math.Clamp(solver.FrameTimeSmoothing, 0.1f, 1f);
        var previous = solver.SmoothedFrameTime is > 0f and <= 1f ? solver.SmoothedFrameTime : dt;
        return previous + alpha * (Math.Clamp(dt, settings.MinFrameTime, settings.MaxFrameTime) - previous);
    }

    private void ScheduleHousekeeping(ClothSettings settings)
    {
        var period = settings.StatsLogInterval > 0 ? TimeSpan.FromSeconds(settings.StatsLogInterval) : StaleSolverAge;
        _housekeeping.Change(period, period);
    }

    private void DoHousekeeping()
    {
        var staleBefore = Environment.TickCount64 - (long)StaleSolverAge.TotalMilliseconds;
        foreach (var (solver, state) in _solvers)
        {
            if (state.LastUpdateTicks < staleBefore)
                _solvers.TryRemove(solver, out _);
        }

        _resetTrace.Prune(staleBefore);

        var settings = Settings;
        var report = _statistics.TakeReport(_solvers.Count);
        if (settings.StatsLogInterval > 0)
            _log(report);

        if (settings.TraceLag)
            _lagTrace.Report(settings.Mode, staleBefore);
    }
}
