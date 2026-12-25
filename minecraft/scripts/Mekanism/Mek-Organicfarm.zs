import crafttweaker.item.IItemStack;
import mods.mekanism.organicfarm;

// ==================== 配方清单：只需维护这里 ====================
addCropRecipes(<minecraft:wheat_seeds>, <minecraft:wheat>, 3, 24);

// 特例
organicfarm.addRecipe(<minecraft:quartz>, <gas:silicon>, <minecraft:quartz> * 24, null, 0.0);

/* 有副产物的植物
addCropRecipes(, , 6, 24);
*/

addCropRecipes(<farmers_future_delight:warped_fungus>, <farmers_future_delight:warped_stem>, 6, 24);
addCropRecipes(<farmers_future_delight:crimson_fungus>, <farmers_future_delight:crimson_stem>, 6, 24);
addCropRecipes(<farmers_future_delight:cherry_sapling>, <farmers_future_delight:cherry_log>, 6, 24);
addCropRecipes(<farmers_future_delight:pale_oak_sapling>, <farmers_future_delight:pale_oak_log>, 6, 24);
addCropRecipes(<farmers_future_delight:poplar_sapling>, <farmers_future_delight:poplar_log>, 6, 24);

/*无副产物的植物
addPlantRecipes(, 6, 24);
*/
addPlantRecipes(<farmers_future_delight:spore_blossom>, 6, 24);
addPlantRecipes(<farmers_future_delight:shelf_mushroom>, 6, 24);
addPlantRecipes(<farmers_future_delight:moss_block>, 6, 24);
addPlantRecipes(<farmers_future_delight:glow_berries>, 6, 24);
addPlantRecipes(<farmers_future_delight:big_dripleaf>, 6, 24);
addPlantRecipes(<farmers_future_delight:flowering_azalea>, 6, 24);
addPlantRecipes(<farmers_future_delight:azalea>, 6, 24);
addPlantRecipes(<farmers_future_delight:small_dripleaf>, 6, 24);
addPlantRecipes(<farmers_future_delight:bush>, 6, 24);
addPlantRecipes(<farmers_future_delight:red_shrub>, 6, 24);
addPlantRecipes(<farmers_future_delight:firefly_bush>, 6, 24);
addPlantRecipes(<farmersdelight:sandy_shrub>, 6, 24);
addPlantRecipes(<farmers_future_delight:moss_block>, 6, 24);
addPlantRecipes(<farmers_future_delight:pale_moss_block>, 6, 24);

// ==================== 自动注册 ====================
function addCropRecipes(input as IItemStack, output as IItemStack, waterCount as int, nutrientCount as int) as void {
    organicfarm.addRecipe(input, <gas:water>, output * waterCount, input, 1.0);
    organicfarm.addRecipe(input, <gas:nutrientsolution>, output * nutrientCount, input * 4, 1.0);
}

function addPlantRecipes(plant as IItemStack, waterCount as int, nutrientCount as int) as void {
    organicfarm.addRecipe(plant, <gas:water>, plant * waterCount, null, 0.0);
    organicfarm.addRecipe(plant, <gas:nutrientsolution>, plant * nutrientCount, null, 0.0);
}
