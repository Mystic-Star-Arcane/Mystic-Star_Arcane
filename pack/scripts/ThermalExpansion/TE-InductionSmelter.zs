import mods.thermalexpansion.InductionSmelter;

/*感应炉
mods.thermalexpansion.InductionSmelter.addRecipe(输出, 主输入, 副输入, 能量, 额外输出（可选）, 概率（可选）);
mods.thermalexpansion.InductionSmelter.addRecipe(, , , , , );
*/

mods.thermalexpansion.InductionSmelter.addRecipe(<farmers_future_delight:netherite_scrap> * 3, <farmers_future_delight:ancient_debris>, <thermalfoundation:material:866>, 4000, <thermalfoundation:material:865>, 75);
mods.thermalexpansion.InductionSmelter.addRecipe(<farmers_future_delight:netherite_scrap> * 2, <farmers_future_delight:ancient_debris>, <thermalfoundation:material:865>, 4000, <thermalfoundation:material:864>, 75);
mods.thermalexpansion.InductionSmelter.addRecipe(<farmers_future_delight:netherite_scrap> * 2, <farmers_future_delight:ancient_debris>, <minecraft:sand:*>, 4000, <thermalfoundation:material:864>, 5);
mods.thermalexpansion.InductionSmelter.addRecipe(<nuclearcraft:ingot:8>, <nuclearcraft:dust:8>, <minecraft:sand:*>, 4000, <thermalfoundation:material:864>, 25);