import mods.nuclearcraft.AlloyFurnace;

/*
mods.nuclearcraft.AlloyFurnace.addRecipe(IIngredient itemInput1, IIngredient itemInput2, IIngredient itemOutput, @Optional double timeMultiplier, @Optional double powerMultiplier, @Optional double processRadiation);
mods.nuclearcraft.AlloyFurnace.addRecipe(输入, 输入, 输出, 时间（乘数）, 能量（乘数）, 辐射（乘数）);
mods.nuclearcraft.AlloyFurnace.addRecipe(, , , , , );
*/

mods.nuclearcraft.AlloyFurnace.addRecipe(<thermalfoundation:material:770> * 4, <thermalfoundation:material:67>, <thermalfoundation:glass:3>, 1.0, 1.0, 0.0);
mods.nuclearcraft.AlloyFurnace.addRecipe(<ore:blockGlassHardened>, <thermalfoundation:material:67>, <thermalfoundation:glass:3>, 1.0, 1.0, 0.0);
mods.nuclearcraft.AlloyFurnace.addRecipe(<thermalfoundation:material:161>, <minecraft:redstone> * 2, <redstonearsenal:material:32>, 1.0, 1.0, 0.0);
mods.nuclearcraft.AlloyFurnace.addRecipe(<thermalfoundation:storage_alloy:1>, <minecraft:redstone_block> * 2, <redstonearsenal:storage>, 9.0, 9.0, 0.0);
