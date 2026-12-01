import mods.thermalexpansion.RedstoneFurnace;

/*红石炉

普通
mods.thermalexpansion.RedstoneFurnace.addRecipe(IItemStack output, IItemStack input, int energy);
mods.thermalexpansion.RedstoneFurnace.addRecipe(, , );
高温热解转化
mods.thermalexpansion.RedstoneFurnace.addPyrolysisRecipe(IItemStack output, IItemStack input, int energy, int creosote);
mods.thermalexpansion.RedstoneFurnace.addPyrolysisRecipe(, , , );
*/

//初级炭材料
mods.thermalexpansion.RedstoneFurnace.addPyrolysisRecipe(<contenttweaker:basic_carbon_material>, <immersiveengineering:material:17>, 2000, 100);

//石墨粉
mods.thermalexpansion.RedstoneFurnace.addPyrolysisRecipe(<nuclearcraft:dust:8>, <contenttweaker:shaped_basic_carbon>, 2000, 100);

//焦炭
mods.thermalexpansion.RedstoneFurnace.addPyrolysisRecipe(<thermalfoundation:material:802>, <arcane_core:bituminous_coal>, 2000, 50);