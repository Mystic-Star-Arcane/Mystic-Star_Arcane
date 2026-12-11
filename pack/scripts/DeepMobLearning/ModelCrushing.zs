#loader crushed_raw_postinit
#modloaded arcane_core zenutils deepmoblearning thermalexpansion nuclearcraft mekanism ic2_tweaker cogworkbridge

import crafttweaker.data.IData;
import crafttweaker.item.IItemStack;
import mods.cogworkbridge.Recipes;
import mods.ic2.Macerator;
import native.java.lang.Math;
import native.crafttweaker.api.minecraft.CraftTweakerMC;
import native.mustapelto.deepmoblearning.common.metadata.MetadataManager;
import native.com.arcanecore.compat.crushing.DeepMobTierData;
import native.com.arcanecore.compat.crushing.TaggedCrushingInput;
import native.com.arcanecore.compat.crushing.ThermalModelCrushing;
import native.com.arcanecore.compat.crushing.CrushingMachineIntegration;

function addModelCrushing(model as IItemStack, tier as int, output as IItemStack) {
    // Show the tier in JEI, but only require this NBT field on the input.
    val tag as IData[string] = {tier: tier as IData};
    val template = model.withTag(tag as IData, false);
    val input = CraftTweakerMC.getItemStack(template);
    val product = CraftTweakerMC.getItemStack(output);
    val inputForWheel = template.only(function(stack as IItemStack) as bool {
        return TaggedCrushingInput.matches(input, CraftTweakerMC.getItemStack(stack));
    });

    ThermalModelCrushing.addTaggedRecipe(input, product, 4000);
    CrushingMachineIntegration.addManufactoryRecipe(input, product, 1.0, 1.0, 0.0);
    CrushingMachineIntegration.addMekanismCrusherRecipe(input, product);
    Macerator.addRecipe(output, template);
    val id = model.definition.id;
    Recipes.addRecipe("crushing", "mystic_star/crushing_wheel/" + id.substring(id.indexOf(":") + 1) + "/" + tier,
        inputForWheel, [output], [1.0], 100);
}

val fragment = <deepmoblearning:glitch_fragment>;
val minimumTier = 2;
val highestTier = MetadataManager.getMaxDataModelTier();
var tier = MetadataManager.getMinDataModelTier();
var kills = 0 as long;
var carry = 0 as long;
val definitions = game.items;
var added = false;

while (tier <= highestTier) {
    if (tier >= minimumTier) {
        val amount = Math.sqrt(kills as double) as int;
        if (amount > 0 && amount <= fragment.maxStackSize) {
            for item in definitions {
                if (item.id.startsWith("deepmoblearning:data_model_")) {
                    addModelCrushing(item.makeStack(0), tier, fragment * amount);
                    added = true;
                }
            }
            print("Model crushing: tier " + tier + ", " + kills + " kills -> " + amount + " glitch fragments");
        }
    }
    if (tier == highestTier) break;
    val progression = DeepMobTierData.read(tier);
    if (progression.length != 2) break;
    val perKill = progression[1] as long;
    if (perKill <= 0) break;
    val required = progression[0] as long;
    // DME carries excess data and can advance at most one tier per kill.
    val one = 1 as long;
    var stageKills = (required - carry + perKill - one) / perKill;
    if (stageKills < one) stageKills = one;
    kills += stageKills;
    carry += stageKills * perKill - required;
    val next = MetadataManager.getNextDataModelTier(tier);
    if (next <= tier) break;
    tier = next;
}

if (added) CrushingMachineIntegration.refreshManufactory();
