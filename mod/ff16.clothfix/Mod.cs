using System.Diagnostics;
using System.Drawing;
using ff16.clothfix.Bonamik;
using ff16.clothfix.Configuration;
using ff16.clothfix.Template;
using Reloaded.Hooks.ReloadedII.Interfaces;
using Reloaded.Memory.SigScan.ReloadedII.Interfaces;
using Reloaded.Mod.Interfaces;

namespace ff16.clothfix;

/// <summary>
/// Finds the Bonamik functions in the game and hooks them with <see cref="ClothFix"/>.
/// </summary>
public class Mod : ModBase
{
    private readonly ILogger _logger = null!;
    private readonly ClothFix _clothFix = null!;

    public Mod(ModContext context)
    {
        _logger = context.Logger;
        _clothFix = new ClothFix(ClothSettings.From(context.Configuration), Log);

        var hooks = context.Hooks ?? throw new InvalidOperationException("Reloaded.SharedLib.Hooks is not loaded.");
        IStartupScanner? scanner = null;
        if (context.ModLoader.GetController<IStartupScanner>()?.TryGetTarget(out scanner) != true || scanner is null)
            throw new InvalidOperationException("Reloaded.Memory.SigScan.ReloadedII is not loaded.");

        var gameBase = Process.GetCurrentProcess().MainModule!.BaseAddress;

        void Find(string name, string signature, Action<nint> found) =>
            scanner.AddMainModuleScan(signature, result =>
            {
                if (!result.Found)
                {
                    Log($"{name} not found, so it stays unpatched. Is this ffxvi.exe 1.03?", Color.Red);
                    return;
                }

                var address = gameBase + result.Offset;
                Log($"{name} found at 0x{address:X}");
                found(address);
            });

        Find("Bonamik solver entry", BonamikFunctions.SolveSignature, address => _clothFix.HookSolve(hooks, address));
        Find("Bonamik timestep estimator", BonamikFunctions.UpdateTimestepSignature, address => _clothFix.HookUpdateTimestep(hooks, address));
        Find("Bonamik tuning blend", BonamikFunctions.ApplyParameterRateSignature, _clothFix.UseApplyParameterRate);

        Log($"Loaded: {_clothFix.Settings}");
    }

    public override bool CanSuspend() => true;

    public override void Suspend() => _clothFix.Suspend();

    public override void Resume() => _clothFix.Resume();

    public override void Disposing() => _clothFix.Dispose();

    public override void ConfigurationUpdated(Config configuration)
    {
        _clothFix.Settings = ClothSettings.From(configuration);
        Log($"Settings applied: {_clothFix.Settings}");
    }

    private void Log(string message) => Log(message, Color.LightSkyBlue);

    private void Log(string message, Color color) => _logger.WriteLineAsync($"[ff16.clothfix] {message}", color);

    /// <summary>Placeholder the template's <see cref="Startup"/> holds until the mod loader starts the mod.</summary>
    public Mod() { }
}
