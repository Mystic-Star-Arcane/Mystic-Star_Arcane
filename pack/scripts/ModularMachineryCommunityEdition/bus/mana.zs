// 魔力输入仓
recipes.addShaped(<modularmachinery:blockmanaproviderinput> * 1, [[<botania:livingrock:0>, <botania:storage:1>, <botania:livingrock:0>], [<botania:storage:1>, <botaniverse:morepool>, <botania:storage:1>],[<botania:livingrock:0>, <botania:storage:1>, <botania:livingrock:0>]]);

// 魔力输出仓
recipes.addShaped(<modularmachinery:blockmanaprovideroutput> * 1, [[<botania:storage:1>, <botania:livingrock:0>, <botania:storage:1>], [<botania:livingrock:0>, <botaniverse:morepool>, <botania:livingrock:0>],[<botania:storage:1>, <botania:livingrock:0>, <botania:storage:1>]]);

//火花魔力输入
recipes.addShapeless("guguutilssparkmanahatch", <gugu-utils:sparkmanahatch> * 1, [
    <botania:spark>,<modularmachinery:blockmanaproviderinput>
]);
//火花魔力输出
recipes.addShapeless("guguutilssparkmanahatch1", <gugu-utils:sparkmanahatch:1> * 1, [
    <botania:spark>,<modularmachinery:blockmanaprovideroutput>
]);
