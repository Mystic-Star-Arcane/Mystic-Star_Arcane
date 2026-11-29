import mods.nuclearcraft.RockCrusher;

/*岩石破碎机
mods.nuclearcraft.RockCrusher.addRecipe(IIngredient itemInput, IIngredient itemOutput1, IIngredient itemOutput2, IIngredient itemOutput3, @Optional double timeMultiplier, @Optional double powerMultiplier, @Optional double processRadiation);
mods.nuclearcraft.RockCrusher.addRecipe(, , , , , , );
*/
mods.nuclearcraft.RockCrusher.addRecipe(<farmers_future_delight:cobbled_deepslate>, <mekanism:dust:7> * 2, <nuclearcraft:dust:7> * 4, <nuclearcraft:dust:3> * 1, 0.2, 5, 0.0);
mods.nuclearcraft.RockCrusher.addRecipe(<minecraft:stained_hardened_clay:*>, <minecraft:dye:4> * 3, <thermalfoundation:material:17> * 8, <minecraft:clay_ball> * 1, 0.2, 5, 0.0);