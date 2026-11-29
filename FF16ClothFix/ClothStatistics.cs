using System.Diagnostics;

namespace FF16ClothFix;

/// <summary>
/// Counters for the periodic stats line, for checking the fix from the log.
/// Hooks add their totals once per call, so threads contend once per solver update, not per particle.
/// </summary>
public sealed class ClothStatistics
{
    private long _solverUpdates;
    private long _fixedSteps;
    private long _frameTimeMicroseconds;
    private long _droppedTimeMicroseconds;
    private long _blendedParticles;
    private long _animatedParticles;
    private long _anchoredParticles;
    private long _pausedCalls;
    private long _pausedLiveCalls;
    private long _lateLatches;
    private long _movingOutputs;
    private long _reversedOutputs;
    private int _minFrameTimeBits = int.MaxValue;
    private int _maxFrameTimeBits;
    private int _finestFrameTimeChangeBits = int.MaxValue;
    private long _windowStart = Stopwatch.GetTimestamp();

    public void AddUpdate(float frameTime, float droppedTime, int fixedSteps, int blendedParticles, int animatedParticles, int anchoredParticles)
    {
        Interlocked.Increment(ref _solverUpdates);
        Interlocked.Add(ref _frameTimeMicroseconds, (long)(frameTime * 1e6f));
        Interlocked.Add(ref _droppedTimeMicroseconds, (long)(droppedTime * 1e6f));
        Interlocked.Add(ref _fixedSteps, fixedSteps);
        Interlocked.Add(ref _blendedParticles, blendedParticles);
        Interlocked.Add(ref _animatedParticles, animatedParticles);
        Interlocked.Add(ref _anchoredParticles, anchoredParticles);
    }

    /// <summary>
    /// Records a fixed-rate call the game made with no time to simulate (dt &lt;= 1e-8 s), such as on a pause.
    /// </summary>
    /// <param name="live">Whether the solver had fixed-rate state from recent updates.</param>
    public void AddPausedCall(bool live)
    {
        Interlocked.Increment(ref _pausedCalls);
        if (live)
            Interlocked.Increment(ref _pausedLiveCalls);
    }

    /// <summary>Records particles first seen animated by the game well after their solver's state was created.</summary>
    public void AddLateLatches(int count)
    {
        if (count > 0)
            Interlocked.Add(ref _lateLatches, count);
    }

    /// <summary>Records <see cref="OutputJitter.Measure"/> for one call.</summary>
    public void AddJitter(int moving, int reversed)
    {
        if (moving == 0)
            return;

        Interlocked.Add(ref _movingOutputs, moving);
        Interlocked.Add(ref _reversedOutputs, reversed);
    }

    /// <summary>
    /// Records the range of frame times the game passes, and the smallest change between a solver's
    /// consecutive frame times, which shows whether the game's clock has lost precision.
    /// </summary>
    public void AddFrameTime(float frameTime, float previousFrameTime)
    {
        if (!(frameTime > 0f))
            return;

        var bits = BitConverter.SingleToInt32Bits(frameTime); // positive floats order like their bits
        InterlockedMin(ref _minFrameTimeBits, bits);
        InterlockedMax(ref _maxFrameTimeBits, bits);

        var change = MathF.Abs(frameTime - previousFrameTime);
        if (previousFrameTime > 0f && change > 0f)
            InterlockedMin(ref _finestFrameTimeChangeBits, BitConverter.SingleToInt32Bits(change));
    }

    /// <summary>Formats per-second rates since the last report and starts a new window.</summary>
    public string TakeReport(int solverCount)
    {
        var now = Stopwatch.GetTimestamp();
        var seconds = Math.Max(Stopwatch.GetElapsedTime(Interlocked.Exchange(ref _windowStart, now), now).TotalSeconds, 1e-3);
        double PerSecond(ref long counter) => Interlocked.Exchange(ref counter, 0) / seconds;
        static float TakeMilliseconds(ref int bits, int empty)
        {
            var taken = Interlocked.Exchange(ref bits, empty);
            return taken == empty ? float.NaN : BitConverter.Int32BitsToSingle(taken) * 1e3f;
        }

        var updates = PerSecond(ref _solverUpdates);
        var steps = PerSecond(ref _fixedSteps);
        var frameTime = PerSecond(ref _frameTimeMicroseconds) / 1e6;
        var droppedTime = PerSecond(ref _droppedTimeMicroseconds) / 1e6;
        var minFrameTime = TakeMilliseconds(ref _minFrameTimeBits, int.MaxValue);
        var maxFrameTime = TakeMilliseconds(ref _maxFrameTimeBits, 0);
        var finestChange = TakeMilliseconds(ref _finestFrameTimeChangeBits, int.MaxValue);
        var moving = Interlocked.Exchange(ref _movingOutputs, 0);
        var reversed = Interlocked.Exchange(ref _reversedOutputs, 0);

        // Steps per second of fed frame time should equal the simulation rate; less means time was dropped.
        return $"{solverCount} solvers, {updates:F0} updates/s, {steps:F0} fixed steps/s for {frameTime:F1} s/s of frame time " +
               $"({(frameTime > 0 ? steps / frameTime : 0):F1} steps per solver-second, {droppedTime:F1} s/s dropped after hitches), " +
               $"{PerSecond(ref _blendedParticles):F0} particles blended/s ({PerSecond(ref _anchoredParticles):F0} following their chain root), " +
               $"{PerSecond(ref _animatedParticles):F0} animated/s, " +
               $"{(moving > 0 ? 100.0 * reversed / moving : 0):F1}% of {moving / seconds:F0} bone moves/s turned back; " +
               $"dt {minFrameTime:F2}-{maxFrameTime:F2} ms (finest change {finestChange:F4} ms), " +
               $"{PerSecond(ref _pausedCalls):F0} paused calls/s ({PerSecond(ref _pausedLiveCalls):F0} on live solvers), " +
               $"{PerSecond(ref _lateLatches):F1} late animated latches/s";
    }

    private static void InterlockedMin(ref int target, int value)
    {
        for (var current = Volatile.Read(ref target); value < current;)
        {
            var seen = Interlocked.CompareExchange(ref target, value, current);
            if (seen == current)
                return;
            current = seen;
        }
    }

    private static void InterlockedMax(ref int target, int value)
    {
        for (var current = Volatile.Read(ref target); value > current;)
        {
            var seen = Interlocked.CompareExchange(ref target, value, current);
            if (seen == current)
                return;
            current = seen;
        }
    }
}
