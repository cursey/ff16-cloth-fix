using System.Collections.Concurrent;
using System.Numerics;
using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Debug measure of how far rendered cloth sits from the animated body, to tell lag from
/// fixed stepping and blending apart from the cloth's own swing. Works with the fix on or off.
/// </summary>
/// <remarks>
/// Before each solver call the game writes every bound bone's animated pose into the particle
/// output. A particle whose output after the call still equals it is animated; for the others the
/// distance between the two is how far the cloth hangs off its animation, in model space.
/// The lag itself is how far each simulated bone's animated pose moved between the moment the
/// rendered cloth pose stands for (a blend of the last two steps' inputs) and now. Vanilla, which
/// simulates every call, has none. Measured relative to each bone's chain root, as the fix blends,
/// it is how far the bone's animation moved within that chain.
/// </remarks>
public sealed unsafe class LagTrace(Action<string> log)
{
    /// <summary>Solvers reported per window: the ones with the most particles among those updated regularly.</summary>
    private const int ReportedSolvers = 4;

    /// <summary>Cutscene characters can be updated as rarely as about 20 times a second.</summary>
    private const float MinReportedCallRate = 10f;

    private readonly ConcurrentDictionary<nint, SolverLag> _solvers = new();

    /// <summary>Records the animated pose the game handed the solver for this call.</summary>
    public void Begin(BonamikSolver* solver)
    {
        var lag = _solvers.GetOrAdd((nint)solver, static _ => new SolverLag());
        lag.Begin(solver);
    }

    /// <summary>Records the solver's own output, before the fix blends it.</summary>
    public void RecordSolverOutput(BonamikSolver* solver)
    {
        if (_solvers.TryGetValue((nint)solver, out var lag))
            lag.RecordSolverOutput(solver->Particles);
    }

    /// <summary>Measures the pose that will be rendered.</summary>
    public void End(BonamikSolver* solver, float dt, in SolverUpdate update)
    {
        if (_solvers.TryGetValue((nint)solver, out var lag))
            lag.End(solver, dt, update);
    }

    public void Clear() => _solvers.Clear();

    /// <summary>Logs the busiest solvers' measurements since the last report and starts a new window.</summary>
    public void Report(string mode, long staleBefore)
    {
        foreach (var (solver, lag) in _solvers)
        {
            if (lag.LastCallTicks < staleBefore)
                _solvers.TryRemove(solver, out _);
        }

        var reports = _solvers
            .Select(pair => (Solver: pair.Key, Report: pair.Value.TakeReport()))
            .Where(entry => entry.Report.CallRate >= MinReportedCallRate)
            .OrderByDescending(entry => entry.Report.Particles)
            .Take(ReportedSolvers);

        foreach (var (solver, report) in reports)
            log($"lag trace {solver:X} [{mode}]: {report}");
    }

    private sealed class SolverLag
    {
        private readonly Lock _lock = new();
        private readonly Histogram _rendered = new();
        private readonly Histogram _solved = new();
        private readonly Histogram _bodySpeed = new();
        private readonly Histogram _lag = new();
        private readonly Histogram _chainLag = new();
        private Vector3[] _animated = [];
        private Vector3[] _animatedAtStep = [];
        private Vector3[] _animatedAtPreviousStep = [];
        private Vector3[] _chainAnimated = [];
        private Vector3[] _chainAnimatedAtStep = [];
        private Vector3[] _chainAnimatedAtPreviousStep = [];
        private int[] _chainRoots = [];
        private nint _chainRootsParticles;
        private int _stepsCaptured;
        private Vector3[] _previousAnimated = [];
        private Vector3[] _solverOutput = [];
        private Quaternion[] _rootRotationAtStep = [];
        private bool _hasSolverOutput;
        private long _windowStart = Environment.TickCount64;
        private int _calls;
        private int _steps;
        private int _idleCalls;
        private int _multiStepCalls;
        private int _particles;
        private int _simulated;
        private int _carried;
        private float _carryWeightSum;
        private float _carryWeightMax;
        private int _carryWeightCount;
        private double _rootTurnSeen;
        private double _rootTurnActual;
        private int _rootTurnSamples;

        public long LastCallTicks { get; private set; }

        public void Begin(BonamikSolver* solver)
        {
            var particles = solver->Particles;
            lock (_lock)
            {
                if (particles.Length != _animated.Length)
                {
                    _chainAnimated = new Vector3[particles.Length];
                    _chainAnimatedAtStep = new Vector3[particles.Length];
                    _chainAnimatedAtPreviousStep = new Vector3[particles.Length];
                    _animated = new Vector3[particles.Length];
                    _previousAnimated = new Vector3[particles.Length];
                    _solverOutput = new Vector3[particles.Length];
                    _animatedAtStep = new Vector3[particles.Length];
                    _animatedAtPreviousStep = new Vector3[particles.Length];
                    _stepsCaptured = 0;
                    _rootRotationAtStep = new Quaternion[particles.Length];
                    _previousAnimated.AsSpan().Fill(new Vector3(float.NaN));
                }

                (_previousAnimated, _animated) = (_animated, _previousAnimated);
                for (var i = 0; i < particles.Length; i++)
                    _animated[i] = particles[i].OutputPosition;

                if ((nint)solver->ParticleArray != _chainRootsParticles || _chainRoots.Length != particles.Length)
                {
                    _chainRoots = ParticleTree.FindChainRoots(solver);
                    _chainRootsParticles = (nint)solver->ParticleArray;
                }

                // Each bone's animated position in its chain root's animated frame.
                for (var i = 0; i < particles.Length; i++)
                {
                    var root = _chainRoots[i];
                    ref readonly var frame = ref particles[root >= 0 ? root : i].Output;
                    _chainAnimated[i] = root >= 0
                        ? Vector3.Transform(_animated[i] - frame.Position, Quaternion.Conjugate(Quaternion.Normalize(frame.Rotation)))
                        : _animated[i];
                }

                _hasSolverOutput = false;
            }
        }

        public void RecordSolverOutput(ReadOnlySpan<BonamikParticle> particles)
        {
            lock (_lock)
            {
                if (particles.Length != _solverOutput.Length)
                    return;

                for (var i = 0; i < particles.Length; i++)
                    _solverOutput[i] = particles[i].OutputPosition;
                _hasSolverOutput = true;
            }
        }

        public void End(BonamikSolver* solver, float dt, in SolverUpdate update)
        {
            var particles = solver->Particles;
            lock (_lock)
            {
                if (particles.Length != _animated.Length)
                    return;

                LastCallTicks = Environment.TickCount64;
                _calls++;
                _steps += update.Steps;
                _idleCalls += update.Steps == 0 ? 1 : 0;
                _multiStepCalls += update.Steps > 1 ? 1 : 0;
                _particles = particles.Length;

                if (update.Steps > 0)
                {
                    (_animatedAtPreviousStep, _animatedAtStep) = (_animatedAtStep, _animatedAtPreviousStep);
                    _animated.AsSpan().CopyTo(_animatedAtStep);
                    (_chainAnimatedAtPreviousStep, _chainAnimatedAtStep) = (_chainAnimatedAtStep, _chainAnimatedAtPreviousStep);
                    _chainAnimated.AsSpan().CopyTo(_chainAnimatedAtStep);
                    _stepsCaptured = Math.Min(_stepsCaptured + 1, 2);
                }

                // The time the rendered pose stands for: blended between the last two steps, or the last step.
                var blended = update.FixedRate && update.Blended > 0;

                var simulated = 0;
                var carried = 0;
                for (var i = 0; i < particles.Length; i++)
                {
                    ref readonly var particle = ref particles[i];
                    if (!particle.HasOutput)
                        continue;

                    var animated = _animated[i];
                    var rendered = Vector3.Distance(particle.OutputPosition, animated);
                    if (rendered < 1e-6f)
                    {
                        // Animated: how fast the body under the cloth moves.
                        if (dt > 1e-4f && !float.IsNaN(_previousAnimated[i].X))
                            _bodySpeed.Add(Vector3.Distance(animated, _previousAnimated[i]) / dt);
                        continue;
                    }

                    simulated++;
                    _rendered.Add(rendered);
                    _solved.Add(_hasSolverOutput ? Vector3.Distance(_solverOutput[i], animated) : rendered);

                    if (_stepsCaptured == 2)
                    {
                        var shownAnimation = blended
                            ? Vector3.Lerp(_animatedAtPreviousStep[i], _animatedAtStep[i], update.Blend)
                            : _animatedAtStep[i];
                        _lag.Add(Vector3.Distance(shownAnimation, animated));

                        var shownChainAnimation = blended
                            ? Vector3.Lerp(_chainAnimatedAtPreviousStep[i], _chainAnimatedAtStep[i], update.Blend)
                            : _chainAnimatedAtStep[i];
                        _chainLag.Add(Vector3.Distance(shownChainAnimation, _chainAnimated[i]));
                    }

                    if (particle.Kind == 0)
                    {
                        carried++;
                        var weight = CarryWeight(solver, particle);
                        _carryWeightSum += weight;
                        _carryWeightMax = Math.Max(_carryWeightMax, weight);
                        _carryWeightCount++;
                    }
                }

                _simulated = simulated;
                _carried = carried;

                if (update.Steps > 0)
                    MeasureRootTurn(solver);
            }
        }

        /// <summary>
        /// On a step, compares the root rotation the carry uses (since the previous call) with the
        /// rotation since the previous step.
        /// </summary>
        private void MeasureRootTurn(BonamikSolver* solver)
        {
            var particles = solver->Particles;
            foreach (var index in solver->RootIndices)
            {
                if (index >= particles.Length)
                    continue;

                ref readonly var root = ref particles[(int)index];
                var now = root.InputRotation; // after the call: this call's animated rotation
                var seen = Angle(root.PreviousInputRotation, now);
                var atStep = _rootRotationAtStep[index];
                if (atStep != default)
                {
                    _rootTurnSeen += seen;
                    _rootTurnActual += Angle(atStep, now);
                    _rootTurnSamples++;
                }

                _rootRotationAtStep[index] = now;
            }
        }

        public LagReport TakeReport()
        {
            lock (_lock)
            {
                var now = Environment.TickCount64;
                var seconds = Math.Max((now - _windowStart) / 1000f, 1e-3f);
                var report = new LagReport(
                    _particles, _simulated, _carried,
                    _calls / seconds, _steps / seconds,
                    _calls > 0 ? (float)_idleCalls / _calls : 0f, _calls > 0 ? (float)_multiStepCalls / _calls : 0f,
                    _lag.Summary(), _chainLag.Summary(), _rendered.Summary(), _solved.Summary(), _bodySpeed.Summary(),
                    _carryWeightCount > 0 ? _carryWeightSum / _carryWeightCount : 0f, _carryWeightMax,
                    _rootTurnSamples > 0 ? (float)(_rootTurnSeen / _rootTurnSamples) : 0f,
                    _rootTurnSamples > 0 ? (float)(_rootTurnActual / _rootTurnSamples) : 0f);

                _windowStart = now;
                _calls = _steps = _idleCalls = _multiStepCalls = 0;
                _carryWeightSum = _carryWeightMax = 0f;
                _carryWeightCount = 0;
                _rootTurnSeen = _rootTurnActual = 0;
                _rootTurnSamples = 0;
                _rendered.Clear();
                _solved.Clear();
                _bodySpeed.Clear();
                _lag.Clear();
                _chainLag.Clear();
                return report;
            }
        }

        /// <summary>The weight 0x1408B7700 blends a particle toward its root's rotation by.</summary>
        private static float CarryWeight(BonamikSolver* solver, in BonamikParticle particle) =>
            particle.CarryGroup < 64
                ? Math.Min(1f, solver->CarryGroupWeights[particle.CarryGroup] * particle.CarryScale * solver->CarryWeight)
                : float.NaN;

        /// <summary>Rotation angle between two unit quaternions, in degrees.</summary>
        private static float Angle(Quaternion from, Quaternion to)
        {
            var dot = Math.Min(Math.Abs(Quaternion.Dot(from, to)), 1f);
            return 2f * MathF.Acos(dot) * (180f / MathF.PI);
        }
    }

    /// <summary>One solver's measurements over a report window.</summary>
    private readonly record struct LagReport(
        int Particles, int Simulated, int Carried,
        float CallRate, float StepRate, float IdleCallShare, float MultiStepCallShare,
        Histogram.Percentiles Lag, Histogram.Percentiles ChainLag, Histogram.Percentiles Rendered, Histogram.Percentiles Solved, Histogram.Percentiles BodySpeed,
        float CarryWeightMean, float CarryWeightMax,
        float RootTurnSeen, float RootTurnActual)
    {
        public override string ToString() =>
            $"{Particles} particles ({Simulated} simulated, {Carried} carried), {CallRate:F0} calls/s, {StepRate:F0} steps/s " +
            $"({IdleCallShare:P0} of calls without a step, {MultiStepCallShare:P0} with several); " +
            $"body moved since the shown pose {Lag.InMillimetres()}, within the chain {ChainLag.InMillimetres()}; off animation rendered {Rendered.InMillimetres()}, solver output {Solved.InMillimetres()}; " +
            $"body speed {BodySpeed.P50:F2}/{BodySpeed.P95:F2}/{BodySpeed.Max:F2} m/s; " +
            $"carry weight mean {CarryWeightMean:F2} max {CarryWeightMax:F2}; " +
            $"root turn per step: carry sees {RootTurnSeen:F2} deg of {RootTurnActual:F2} deg";
    }

    /// <summary>Fixed-bin histogram of non-negative samples, for percentiles without storing them.</summary>
    private sealed class Histogram
    {
        private const float BinWidth = 0.0005f;
        private const int BinCount = 4000;

        private readonly long[] _bins = new long[BinCount + 1]; // the last bin collects overflow
        private long _count;
        private float _max;

        public void Add(float value)
        {
            if (!float.IsFinite(value))
                return;

            _bins[Math.Clamp((int)(value / BinWidth), 0, BinCount)]++;
            _count++;
            _max = Math.Max(_max, value);
        }

        public void Clear()
        {
            Array.Clear(_bins);
            _count = 0;
            _max = 0f;
        }

        public Percentiles Summary() => new(Percentile(0.5), Percentile(0.95), _max, _count);

        private float Percentile(double fraction)
        {
            if (_count == 0)
                return 0f;

            var target = (long)Math.Ceiling(fraction * _count);
            long seen = 0;
            for (var i = 0; i < _bins.Length; i++)
            {
                seen += _bins[i];
                if (seen >= target)
                    return (i + 0.5f) * BinWidth;
            }

            return _max;
        }

        public readonly record struct Percentiles(float P50, float P95, float Max, long Count)
        {
            public string InMillimetres() => $"p50/p95/max {P50 * 1e3f:F1}/{P95 * 1e3f:F1}/{Max * 1e3f:F0} mm";
        }
    }
}
