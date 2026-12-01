import mods.thaumcraft.Crucible;

/*
mods.thaumcraft.Crucible.registerRecipe(名称, 研究（可选）, 输出, 输入, [要素]);
mods.thaumcraft.Crucible.registerRecipe("", "", , , []);
*/

//黄铜
mods.thaumcraft.Crucible.registerRecipe("thaumcraftingot2", "BASEALCHEMY", <thaumcraft:ingot:2>, <ore:ingotCopper>, [<aspect:instrumentum> * 5]);
//秘银
mods.thaumcraft.Crucible.registerRecipe("thaumadditionsmithrilliumingot", "TAR_MITHRILLIUM", <thaumadditions:mithrillium_ingot>, <thermalfoundation:material:136>, [<aspect:vitreus> * 60 , <aspect:metallum> * 60 , <aspect:potentia> * 30 ,<aspect:alienis> * 20 ,<aspect:praecantatio> * 20]);
//赛特斯石英水晶
mods.thaumcraft.Crucible.registerRecipe("appliedenergistics2material", "HEDGEALCHEMY", <appliedenergistics2:material> * 2, <appliedenergistics2:material>, [<aspect:aqua> * 5,<aspect:vitreus> * 1]);
//充能赛特斯石英水晶
mods.thaumcraft.Crucible.registerRecipe("appliedenergistics2material1", "HEDGEALCHEMY", <appliedenergistics2:material:1> * 2, <appliedenergistics2:material:1>, [<aspect:aqua> * 5,<aspect:vitreus> * 1]);
//巫师
mods.thaumcraft.Crucible.registerRecipe("minecraftspawneggwithTagEntityTagidancientspellcraftclasswizard", "", <minecraft:spawn_egg>.withTag({EntityTag: {id: "ancientspellcraft:class_wizard"}}) , <isorropia:incubated_egg>, [<aspect:vitreus> * 11 , <aspect:desiderium> * 7]);
//巫师
mods.thaumcraft.Crucible.registerRecipe("minecraftspawneggwithTagEntityTagidebwizardrywizard", "", <minecraft:spawn_egg>.withTag({EntityTag: {id: "ebwizardry:wizard"}}), <isorropia:incubated_egg>, [<aspect:permutatio> * 11 , <aspect:desiderium> * 7]);