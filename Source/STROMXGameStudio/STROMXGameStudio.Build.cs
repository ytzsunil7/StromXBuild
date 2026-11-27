using UnrealBuildTool;

public class STROMXGameStudio : ModuleRules
{
    public STROMXGameStudio(ReadOnlyTargetRules Target) : base(Target)
    {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
        PublicDependencyModuleNames.AddRange(new string[]
        {
            "Core", "CoreUObject", "Engine", "InputCore",
            "EnhancedInput", "HTTP", "Json", "JsonUtilities"
        });
    }
}