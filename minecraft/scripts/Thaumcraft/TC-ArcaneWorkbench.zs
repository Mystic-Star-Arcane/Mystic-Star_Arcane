import mods.thaumcraft.ArcaneWorkbench;

/*
mods.thaumcraft.ArcaneWorkbench.removeRecipe(输出);
mods.thaumcraft.ArcaneWorkbench.removeRecipe();
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe(名字, 研究（可选）, 灵气, [水晶] , 输出, [[三个], [三个] , [三个]]);
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("", "", , [], , [[],[],[]]);
mods.thaumcraft.ArcaneWorkbench.registerShapelessRecipe(名字, 研究（可选）, 灵气, [水晶] , 输出, [输入] );
mods.thaumcraft.ArcaneWorkbench.registerShapelessRecipe("", "", , [], , []);
*/

//黎明图腾
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("thaumadditionsdawntotem", "TAR_TOTEMS", 50, [<aspect:ordo> , <aspect:aer>], <thaumadditions:dawn_totem>, [[<thaumcraft:plank_silverwood> , <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "auram"}]}) , <thaumcraft:plank_silverwood>],[<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "auram"}]}) , <thaumadditions:chiseled_amber_block> , <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "auram"}]})],[<thaumcraft:plank_silverwood> , <thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "auram"}]}) , <thaumcraft:plank_silverwood>]]);

//暮色图腾
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("thaumadditionstwilighttotem", "TAR_TOTEMS", 50, [<aspect:perditio>, <aspect:aer>], <thaumadditions:twilight_totem>, [[<ore:taint_planks>,<thaumcraft:fabric>,<ore:taint_planks>],[<thaumcraft:fabric>,<thaumcraft:crystal_essence>.withTag({"Aspects": [{"amount": 1, "key": "vitium"}]}),<thaumcraft:fabric>],[<ore:taint_planks>,<thaumcraft:fabric>,<ore:taint_planks>]]);

//源质输入仓
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("modularmachineryblockaspectproviderinput", "", 50, [<aspect:ignis>, <aspect:aer>, <aspect:aqua>], <modularmachinery:blockaspectproviderinput>, [[<thaumcraft:plate:3>,<thaumcraft:tube>,<thaumcraft:plate:3>],[<thaumcraft:plate:3>,<thaumcraft:jar_normal>,<thaumcraft:plate:3>],[<thaumcraft:ingot:1>,<thaumcraft:ingot:1>,<thaumcraft:ingot:1>]]);

//源质输出仓
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("modularmachineryblockaspectprovideroutput", "", 50, [<aspect:ignis>, <aspect:aer>, <aspect:aqua>], <modularmachinery:blockaspectprovideroutput>, [[<thaumcraft:ingot:1>,<thaumcraft:ingot:1>,<thaumcraft:ingot:1>],[<thaumcraft:plate:3>,<thaumcraft:jar_normal>,<thaumcraft:plate:3>],[<thaumcraft:plate:3>,<thaumcraft:tube>,<thaumcraft:plate:3>]]);

//揭示之护目镜
mods.thaumcraft.ArcaneWorkbench.registerShapedRecipe("thaumcraftgoggleswithTag", "UNLOCKARTIFICE", 50, [], <thaumcraft:goggles>, [[<botania:manaresource:22>,<thaumcraft:ingot:2>,<botania:manaresource:22>],[<botania:manaresource:22>,null,<botania:manaresource:22>],[<isorropia:lens>,<thaumcraft:ingot:2>,<isorropia:lens>]]);