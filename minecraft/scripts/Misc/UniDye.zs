#priority -2
import crafttweaker.item.IIngredient;
import crafttweaker.item.IItemStack;
import crafttweaker.oredict.IOreDictEntry;

function addDyeConversion(color as string, entry as IOreDictEntry, output as IItemStack) {
    var sources as IIngredient = null;
    for item in entry.items {
        val oneItem = item.withAmount(1);
        if (oneItem.matches(output)) {
            continue;
        }
        if (isNull(sources)) {
            sources = oneItem;
        } else {
            sources = sources.or(oneItem);
        }
    }
    if (!isNull(sources)) {
        recipes.addShapeless("mystic_star_unidye_" + color, output, [sources]);
    }
}

addDyeConversion("white", <ore:dyeWhite>, <farmers_future_delight:white_dye>);
addDyeConversion("orange", <ore:dyeOrange>, <minecraft:dye:14>);
addDyeConversion("magenta", <ore:dyeMagenta>, <minecraft:dye:13>);
addDyeConversion("light_blue", <ore:dyeLightBlue>, <minecraft:dye:12>);
addDyeConversion("yellow", <ore:dyeYellow>, <minecraft:dye:11>);
addDyeConversion("lime", <ore:dyeLime>, <minecraft:dye:10>);
addDyeConversion("pink", <ore:dyePink>, <minecraft:dye:9>);
addDyeConversion("gray", <ore:dyeGray>, <minecraft:dye:8>);
addDyeConversion("light_gray", <ore:dyeLightGray>, <minecraft:dye:7>);
addDyeConversion("cyan", <ore:dyeCyan>, <minecraft:dye:6>);
addDyeConversion("purple", <ore:dyePurple>, <minecraft:dye:5>);
addDyeConversion("blue", <ore:dyeBlue>, <farmers_future_delight:blue_dye>);
addDyeConversion("brown", <ore:dyeBrown>, <farmers_future_delight:brown_dye>);
addDyeConversion("green", <ore:dyeGreen>, <minecraft:dye:2>);
addDyeConversion("red", <ore:dyeRed>, <minecraft:dye:1>);
addDyeConversion("black", <ore:dyeBlack>, <farmers_future_delight:black_dye>);
