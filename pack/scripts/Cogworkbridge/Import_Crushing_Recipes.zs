#loader mystic_crushing_early mystic_crushing_late
#modloaded arcane_core zenutils cogworkbridge

import native.com.arcanecore.compat.crushing.CogCrushingRecipes;
import native.com.arcanecore.compat.crushing.CrushingMachineIntegration;

// Keep existing Cog crushing/milling recipes. For new inputs, retain the source's
// predicates, required input count, output quantities and chance rolls.
val sourceMachines as string[] = ["thermalexpansion", "nuclearcraft", "mekanism", "ic2"];
val duration = 100;
val wheel = CogCrushingRecipes.beginImport();
for machine in sourceMachines {
    val prefix = "mystic_star:crushing_wheel/imported/" + machine + "/";
    var added = 0;
    for recipe in CrushingMachineIntegration.getRecipes(machine) {
        if (wheel.addIfMissing(prefix, duration, recipe)) added += 1;
    }
    if (added > 0) print("Crushing wheel: copied " + added + " recipes from " + machine);
}
