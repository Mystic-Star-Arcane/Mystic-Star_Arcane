import mods.cogworkbridge.Recipes;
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

// 动力搅拌器：每次消耗 1000 mB 水，以及下列两种物品各 1 个。
// 超级加热；产出 1000 mB 故障奇点液体，无物品产物。
Recipes.addBasin(
    "mixing",
    "mystic_star/mixing/fault_singularity_liquid",
    [<appliedenergistics2:material:47>, <deepmoblearning:glitch_fragment>],
    [<liquid:water> * 1000],
    null,
    <liquid:fault_singularity_liquid> * 1000,
    2
);

