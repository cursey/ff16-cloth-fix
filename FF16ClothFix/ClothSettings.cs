using FF16ClothFix.Configuration;

namespace FF16ClothFix;

/// <summary>
/// A validated, immutable snapshot of <see cref="Config"/>. Hooks read it once per call,
/// so a config saved mid-frame never mixes old and new values.
/// </summary>
public sealed record ClothSettings(
    bool Enabled,
    float SimulationRate,
    bool Interpolate,
    float MaxCatchUpTime,
    float MinFrameTime,
    float MaxFrameTime,
    float TimeScale,
    float ParameterSetFps,
    int StatsLogInterval,
    bool TraceResets,
    bool TraceLag)
{
    public bool UsesFixedRate => Enabled && SimulationRate > 0f;

    /// <summary>Short description of how cloth is being updated, for logs.</summary>
    public string Mode => !Enabled ? "game timing"
        : !UsesFixedRate ? "per-frame, timestep fixed"
        : $"{SimulationRate:F0} Hz, interpolation {(Interpolate ? "on" : "off")}";

    public float FixedStep => 1f / SimulationRate;

    public static ClothSettings From(Config config)
    {
        var simulationRate = Math.Max(config.SimulationRate, 0f);
        var minFrameTime = config.MinFrameTime > 0f ? config.MinFrameTime : 0.002f;

        return new ClothSettings(
            Enabled: config.Enabled,
            SimulationRate: simulationRate,
            Interpolate: config.Interpolate,
            MaxCatchUpTime: simulationRate > 0f ? Math.Max(config.MaxCatchUpTime, 1f / simulationRate) : 0f, // at least one step
            MinFrameTime: minFrameTime,
            MaxFrameTime: Math.Max(config.MaxFrameTime, minFrameTime),
            TimeScale: config.TimeScale > 0f ? config.TimeScale : 1f,
            ParameterSetFps: Math.Max(config.ParameterSetFps, 0f),
            StatsLogInterval: Math.Max(config.StatsLogInterval, 0),
            TraceResets: config.TraceResets,
            TraceLag: config.TraceLag);
    }
}
