using ff16.clothfix.Configuration;

namespace ff16.clothfix;

/// <summary>
/// A validated, immutable snapshot of <see cref="Config"/>. Hooks read it once per call,
/// so a config saved mid-frame never mixes old and new values.
/// </summary>
public sealed record ClothSettings(
    bool Enabled,
    float SimulationRate,
    bool Interpolate,
    int MaxStepsPerFrame,
    float MinFrameTime,
    float MaxFrameTime,
    float TimeScale,
    float ParameterSetFps,
    int StatsLogInterval)
{
    public bool UsesFixedRate => Enabled && SimulationRate > 0f;

    public float FixedStep => 1f / SimulationRate;

    public static ClothSettings From(Config config)
    {
        var minFrameTime = config.MinFrameTime > 0f ? config.MinFrameTime : 0.002f;

        return new ClothSettings(
            Enabled: config.Enabled,
            SimulationRate: Math.Max(config.SimulationRate, 0f),
            Interpolate: config.Interpolate,
            MaxStepsPerFrame: Math.Max(config.MaxStepsPerFrame, 1),
            MinFrameTime: minFrameTime,
            MaxFrameTime: Math.Max(config.MaxFrameTime, minFrameTime),
            TimeScale: config.TimeScale > 0f ? config.TimeScale : 1f,
            ParameterSetFps: Math.Max(config.ParameterSetFps, 0f),
            StatsLogInterval: Math.Max(config.StatsLogInterval, 0));
    }
}
