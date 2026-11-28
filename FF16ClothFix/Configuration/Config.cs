using System.ComponentModel;
using FF16ClothFix.Template.Configuration;

namespace FF16ClothFix.Configuration;

/// <summary>
/// User settings, edited from the Reloaded-II launcher. Saving applies them to the running game.
/// </summary>
public class Config : Configurable<Config>
{
    [Category("Fix")]
    [DisplayName("Enabled")]
    [Description("Off restores the game's own cloth timing, for comparison.")]
    [DefaultValue(true)]
    public bool Enabled { get; set; } = true;

    [Category("Fix")]
    [DisplayName("Simulation Rate (Hz)")]
    [Description("Cloth is simulated in fixed steps of 1/N second. 30 is the rate the cloth is tuned for.\n0 simulates once per frame and only corrects the timestep.")]
    [DefaultValue(30f)]
    public float SimulationRate { get; set; } = 30f;

    [Category("Fix")]
    [DisplayName("Interpolate")]
    [Description("Blends the cloth pose between fixed steps, so it moves smoothly at any frame rate.")]
    [DefaultValue(true)]
    public bool Interpolate { get; set; } = true;

    [Category("Fix")]
    [DisplayName("Max Catch-Up Time (s)")]
    [Description("Most real time a solver catches up on in one update. A longer hitch, such as a load, is dropped instead of simulated.")]
    [DefaultValue(0.25f)]
    public float MaxCatchUpTime { get; set; } = 0.25f;

    [Category("Per-Frame Mode")]
    [DisplayName("Min Frame Time (s)")]
    [Description("Shortest frame time fed to the cloth solver. Only used when Simulation Rate is 0.")]
    [DefaultValue(0.002f)]
    public float MinFrameTime { get; set; } = 0.002f;

    [Category("Per-Frame Mode")]
    [DisplayName("Max Frame Time (s)")]
    [Description("Longest frame time fed to the cloth solver. Only used when Simulation Rate is 0.")]
    [DefaultValue(0.05f)]
    public float MaxFrameTime { get; set; } = 0.05f;

    [Category("Debug")]
    [DisplayName("Time Scale")]
    [Description("Multiplies the cloth timestep. 0.25 gives obvious slow motion.")]
    [DefaultValue(1f)]
    public float TimeScale { get; set; } = 1f;

    [Category("Debug")]
    [DisplayName("Force Parameter Set (fps)")]
    [Description("0 lets the game blend its per-frame-rate cloth tuning. N forces the blend for N fps.")]
    [DefaultValue(0f)]
    public float ParameterSetFps { get; set; } = 0f;

    [Category("Debug")]
    [DisplayName("Stats Log Interval (s)")]
    [Description("Seconds between cloth statistics lines in the Reloaded log. 0 turns them off.")]
    [DefaultValue(5)]
    public int StatsLogInterval { get; set; } = 5;

    [Category("Debug")]
    [DisplayName("Trace Resets")]
    [Description("Logs cloth resets, teleports and large pose jumps, call by call, with the fix on or off.")]
    [DefaultValue(false)]
    public bool TraceResets { get; set; } = false;

    [Category("Debug")]
    [DisplayName("Trace Lag")]
    [Description("Logs, with each stats line, how far the busiest solvers' cloth renders from its animation and how fast the body moves, with the fix on or off.")]
    [DefaultValue(false)]
    public bool TraceLag { get; set; } = false;
}

/// <summary>
/// Allows you to override certain aspects of the configuration creation process (e.g. create multiple configurations).
/// Override elements in <see cref="ConfiguratorMixinBase"/> for finer control.
/// </summary>
public class ConfiguratorMixin : ConfiguratorMixinBase
{
}
