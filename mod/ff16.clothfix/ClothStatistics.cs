using System.Diagnostics;

namespace ff16.clothfix;

/// <summary>
/// Counters for the periodic stats line, the only way to check the fix without seeing the game.
/// Hooks add their totals once per call, so threads contend once per solver update, not per particle.
/// </summary>
public sealed class ClothStatistics
{
    private long _solverUpdates;
    private long _fixedSteps;
    private long _blendedParticles;
    private long _animatedParticles;
    private long _windowStart = Stopwatch.GetTimestamp();

    public void AddUpdate(int fixedSteps, int blendedParticles, int animatedParticles)
    {
        Interlocked.Increment(ref _solverUpdates);
        Interlocked.Add(ref _fixedSteps, fixedSteps);
        Interlocked.Add(ref _blendedParticles, blendedParticles);
        Interlocked.Add(ref _animatedParticles, animatedParticles);
    }

    /// <summary>Formats per-second rates since the last report and starts a new window.</summary>
    public string TakeReport(int solverCount)
    {
        var now = Stopwatch.GetTimestamp();
        var seconds = Math.Max(Stopwatch.GetElapsedTime(Interlocked.Exchange(ref _windowStart, now), now).TotalSeconds, 1e-3);
        double PerSecond(ref long counter) => Interlocked.Exchange(ref counter, 0) / seconds;

        var updates = PerSecond(ref _solverUpdates);
        var steps = PerSecond(ref _fixedSteps);
        return $"{solverCount} solvers, {updates:F0} updates/s, {steps:F0} fixed steps/s " +
               $"({(solverCount > 0 ? steps / solverCount : 0):F1}/s per solver), " +
               $"{PerSecond(ref _blendedParticles):F0} particles blended/s, {PerSecond(ref _animatedParticles):F0} animated/s";
    }
}
