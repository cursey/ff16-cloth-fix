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

    /// <summary>Formats per-second rates since the last report and starts a new window.</summary>
    public string TakeReport(int solverCount)
    {
        var now = Stopwatch.GetTimestamp();
        var seconds = Math.Max(Stopwatch.GetElapsedTime(Interlocked.Exchange(ref _windowStart, now), now).TotalSeconds, 1e-3);
        double PerSecond(ref long counter) => Interlocked.Exchange(ref counter, 0) / seconds;

        var updates = PerSecond(ref _solverUpdates);
        var steps = PerSecond(ref _fixedSteps);
        var frameTime = PerSecond(ref _frameTimeMicroseconds) / 1e6;
        var droppedTime = PerSecond(ref _droppedTimeMicroseconds) / 1e6;

        // Steps per second of fed frame time should equal the simulation rate; less means time was dropped.
        return $"{solverCount} solvers, {updates:F0} updates/s, {steps:F0} fixed steps/s for {frameTime:F1} s/s of frame time " +
               $"({(frameTime > 0 ? steps / frameTime : 0):F1} steps per solver-second, {droppedTime:F1} s/s dropped after hitches), " +
               $"{PerSecond(ref _blendedParticles):F0} particles blended/s ({PerSecond(ref _anchoredParticles):F0} following their chain root), " +
               $"{PerSecond(ref _animatedParticles):F0} animated/s";
    }
}
