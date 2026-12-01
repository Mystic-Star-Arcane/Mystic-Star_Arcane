import mods.botania.Lexicon;


//删除
mods.botania.Lexicon.removeEntry("botania.entry.entropinnyum");
mods.botania.Lexicon.removeCategory("botania.category.botaniverse");
mods.botania.Lexicon.removePage("botania.entry.flightTiara",4);
mods.botania.Lexicon.removeEntry("botania.entry.lebethronSpreader");

//凋灵
mods.botania.Lexicon.addEntry(
    "Wither Aconite",
    "botania.category.generationFlowers", 
    <botania:specialflower>.withTag({type: "wither_aconite"})
);

mods.botania.Lexicon.addTextPage(
    "WitherAconite_Description",
    "Wither Aconite",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botania:specialflower>.withTag({type: "wither_aconite"}),
    "Wither Aconite",
    0
);

//寰宇植物学
mods.botania.Lexicon.addCategory
(
    "botaniverse"
);
    mods.botania.Lexicon.setCategoryIcon("botaniverse", 
    "botania:textures/gui/lexicon/categories/botaniverse.png"
);
//发射器1
mods.botania.Lexicon.addEntry(
    "botaniversemorespreader0",
    "botaniverse",
    <botaniverse:morespreader>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorespreader0_Description",
    "botaniversemorespreader0",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morespreader>,
    "botaniversemorespreader0",
    0
);

//发射器2
mods.botania.Lexicon.addEntry(
    "botaniversemorespreader1",
    "botaniverse",
    <botaniverse:morespreader:1>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorespreader1_Description",
    "botaniversemorespreader1",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morespreader:1>,
    "botaniversemorespreader1",
    0
);

//发射器3
mods.botania.Lexicon.addEntry(
    "botaniversemorespreader2",
    "botaniverse",
    <botaniverse:morespreader:2>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorespreader2_Description",
    "botaniversemorespreader2",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morespreader:2>,
    "botaniversemorespreader2",
    0
);

//发射器4
mods.botania.Lexicon.addEntry(
    "botaniversemorespreader3",
    "botaniverse",
    <botaniverse:morespreader:3>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorespreader3_Description",
    "botaniversemorespreader3",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morespreader:3>,
    "botaniversemorespreader3",
    0
);

//魔力池1
mods.botania.Lexicon.addEntry(
    "botaniversemorepool0",
    "botaniverse",
    <botaniverse:morepool>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorepool0_Description",
    "botaniversemorepool0",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morepool>,
    "botaniversemorepool0",
    0
);

//魔力池2
mods.botania.Lexicon.addEntry(
    "botaniversemorepool1",
    "botaniverse",
    <botaniverse:morepool:1>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorepool1_Description",
    "botaniversemorepool1",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morepool:1>,
    "botaniversemorepool1",
    0
);

//魔力池3
mods.botania.Lexicon.addEntry(
    "botaniversemorepool2",
    "botaniverse",
    <botaniverse:morepool:2>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorepool2_Description",
    "botaniversemorepool2",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morepool:2>,
    "botaniversemorepool2",
    0
);

//魔力池4
mods.botania.Lexicon.addEntry(
    "botaniversemorepool3",
    "botaniverse",
    <botaniverse:morepool:3>
);

mods.botania.Lexicon.addTextPage(
    "botaniversemorepool3_Description",
    "botaniversemorepool3",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:morepool:3>,
    "botaniversemorepool3",
    0
);

//火花1
mods.botania.Lexicon.addEntry(
    "botaniversesparknilfheim",
    "botaniverse",
    <botaniverse:spark_nilfheim>
);

mods.botania.Lexicon.addTextPage(
    "botaniversesparknilfheim_Description",
    "botaniversesparknilfheim",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:spark_nilfheim>,
    "botaniversesparknilfheim",
    0
);

//火花2
mods.botania.Lexicon.addEntry(
    "botaniversesparkmuspelheim",
    "botaniverse",
    <botaniverse:spark_muspelheim>
);

mods.botania.Lexicon.addTextPage(
    "botaniversesparkmuspelheim_Description",
    "botaniversesparkmuspelheim",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:spark_muspelheim>,
    "botaniversesparkmuspelheim",
    0
);

//火花3
mods.botania.Lexicon.addEntry(
    "botaniversesparkalfheim",
    "botaniverse",
    <botaniverse:spark_alfheim>
);

mods.botania.Lexicon.addTextPage(
    "botaniversesparkalfheim_Description",
    "botaniversesparkalfheim",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:spark_alfheim>,
    "botaniversesparkalfheim",
    0
);

//火花4
mods.botania.Lexicon.addEntry(
    "botaniversesparkasgard",
    "botaniverse",
    <botaniverse:spark_asgard>
);

mods.botania.Lexicon.addTextPage(
    "botaniversesparkasgard_Description",
    "botaniversesparkasgard",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <botaniverse:spark_asgard>,
    "botaniversesparkasgard",
    0
);

//催化剂
mods.botania.Lexicon.addEntry(
    "contenttweakerimprintcatalyst",
    "botaniverse",
    <contenttweaker:imprint_catalyst>
);

mods.botania.Lexicon.addTextPage(
    "contenttweakerimprintcatalyst_Description",
    "contenttweakerimprintcatalyst",
    0
);

mods.botania.Lexicon.addRecipeMapping(
    <contenttweaker:imprint_catalyst>,
    "contenttweakerimprintcatalyst",
    0
);

//天翼族之翼 修复
mods.botania.Lexicon.addCraftingPage(
    "botania.page.flightTiara01",
    "botania.entry.flightTiara",
    4,
    "botaniaflighttiara"
);