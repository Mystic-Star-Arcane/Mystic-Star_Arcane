import mods.cogworkbridge.Recipes;
import crafttweaker.item.IIngredient;
/*
// 无需加热
Recipes.addBasin(
    "mixing",
    "mystic_star/mixing/",
    [],   // 物品输入
    [],   // 流体输入
    null, // 物品产物
    null, // 流体产物
    0
);
*/

/*
// 普通加热
Recipes.addBasin(
    "mixing",
    "mystic_star/mixing/",
    [],   // 物品输入
    [],   // 流体输入
    null, // 物品产物
    null, // 流体产物
    1
);
*/

/*
// 超级加热
Recipes.addBasin(
    "mixing",
    "mystic_star/mixing/",
    [],   // 物品输入
    [],   // 流体输入
    null, // 物品产物
    null, // 流体产物
    2
);
*/

Recipes.addBasin(
    "mixing",
    "mystic_star/mixing/fault_singularity_liquid",
    [<appliedenergistics2:material:47>, <deepmoblearning:glitch_fragment>],
    [<liquid:water> * 1000],
    null,
    <liquid:fault_singularity_liquid> * 1000,
    2
);

function rawOreMixingBlock(material as string) as IIngredient {
    val storage = oreDict.get("block" + material);
    var alias = "";
    if (material == "Aluminium") { alias = "Aluminum"; }
    else if (material == "Chromium") { alias = "Chrome"; }
    else if (material == "Rosegold") { alias = "RoseGold"; }

    if (alias != "") {
        val alternate = oreDict.get("block" + alias);
        if (!alternate.empty) {
            if (storage.empty) { return alternate; }
            return storage.or(alternate);
        }
    }
    if (storage.empty) { return null; }
    return storage;
}

var rawOreMixingCount = 0;
var rawOreWithoutStorage = "";
for entry in oreDict.entries {
    val name = entry.name;
    if (!name.startsWith("raw") || name.length <= 3 || entry.empty) { continue; }
    val material = name.substring(3);
    // FFD registers rawX for the item and blockRawX for its compressed form.
    if (oreDict.get("blockRaw" + material).empty) { continue; }
    val storage = rawOreMixingBlock(material);
    if (isNull(storage)) {
        rawOreWithoutStorage += " " + material;
        continue;
    }
    Recipes.addBasin(
        "mixing",
        "mystic_star/mixing/raw_ore/" + material.toLowerCase(),
        [
            storage.reuse(),
            ((<appliedenergistics2:material:35> | <appliedenergistics2:material:54> | <flux_applied:flux_storage_component_1k> | <mekeng:gas_core_1k>| <botania_applie:mana_storage_component_1k>)).reuse(),
        ],
        [<liquid:fault_singularity_liquid> * 10],
        entry.firstItem * 2,
        null,
        2
    );
    rawOreMixingCount += 1;
}
print("[Cogworkbridge/Mixer] Registered " + rawOreMixingCount + " raw ore recipes. No storage block:" + rawOreWithoutStorage);
