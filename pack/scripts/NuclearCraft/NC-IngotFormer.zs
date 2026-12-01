import mods.nuclearcraft.IngotFormer;

/*液体冷却机
mods.nuclearcraft.IngotFormer.addRecipe(ILiquidStack fluidInput, IIngredient itemOutput, @Optional double timeMultiplier, @Optional double powerMultiplier, @Optional double processRadiation);
mods.nuclearcraft.IngotFormer.addRecipe(ILiquidStack 输入, 输出, 时间, 能量, 辐射);
mods.nuclearcraft.IngotFormer.addRecipe( , , , , );
*/

mods.nuclearcraft.IngotFormer.addRecipe(<liquid:enderium> * 250 , <minecraft:ender_pearl>, 0.25, 0.0, 0.0);
mods.nuclearcraft.IngotFormer.addRecipe(<liquid:glowstone> * 250 , <minecraft:glowstone_dust>, 0.25, 0.0, 0.0);
mods.nuclearcraft.IngotFormer.addRecipe(<liquid:redstone> * 100 , <minecraft:redstone>, 0.1, 0.0, 0.0);
mods.nuclearcraft.IngotFormer.addRecipe(<liquid:universal_metal> * 144 , <tconevo:metal:40>, 1.0, 0.0, 0.0);