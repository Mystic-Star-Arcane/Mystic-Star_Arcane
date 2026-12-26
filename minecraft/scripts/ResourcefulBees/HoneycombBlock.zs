import crafttweaker.item.IItemStack;

function addHoneycombBlock(comb as IItemStack, combBlock as IItemStack) {
    val recipeId = "mystic_star_" + combBlock.definition.id.replace("resourcefulbees:", "");
    recipes.addShaped(recipeId, combBlock, [
        [comb, comb],
        [comb, comb]
    ]);
    recipes.addShapeless(recipeId + "_unpack", comb * 4, [combBlock]);
}

// 每种蜜脾只需登记一次：普通蜜脾、蜜脾块。
addHoneycombBlock(<resourcefulbees:aluminum_honeycomb>, <resourcefulbees:aluminum_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:andesite_alloy_honeycomb>, <resourcefulbees:andesite_alloy_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:brass_honeycomb>, <resourcefulbees:brass_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:copper_honeycomb>, <resourcefulbees:copper_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:fiery_honeycomb>, <resourcefulbees:fiery_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:glowstone_honeycomb>, <resourcefulbees:glowstone_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:infinity_honeycomb>, <resourcefulbees:infinity_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:iridium_honeycomb>, <resourcefulbees:iridium_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:ironwood_honeycomb>, <resourcefulbees:ironwood_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:irradium_honeycomb>, <resourcefulbees:irradium_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:knightmetal_honeycomb>, <resourcefulbees:knightmetal_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:lead_honeycomb>, <resourcefulbees:lead_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:mithril_honeycomb>, <resourcefulbees:mithril_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:neutronium_honeycomb>, <resourcefulbees:neutronium_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:nickel_honeycomb>, <resourcefulbees:nickel_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:obsidian_honeycomb>, <resourcefulbees:obsidian_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:osmium_honeycomb>, <resourcefulbees:osmium_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:platinum_honeycomb>, <resourcefulbees:platinum_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:refined_glowstone_honeycomb>, <resourcefulbees:refined_glowstone_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:refined_obsidian_honeycomb>, <resourcefulbees:refined_obsidian_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:silver_honeycomb>, <resourcefulbees:silver_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:starlight_honeycomb>, <resourcefulbees:starlight_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:steeleaf_honeycomb>, <resourcefulbees:steeleaf_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:tin_honeycomb>, <resourcefulbees:tin_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:uranium_honeycomb>, <resourcefulbees:uranium_honeycomb_block>);
addHoneycombBlock(<resourcefulbees:void_metal_honeycomb>, <resourcefulbees:void_metal_honeycomb_block>);
