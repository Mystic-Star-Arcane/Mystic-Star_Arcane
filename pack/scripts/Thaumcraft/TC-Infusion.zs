import mods.thaumcraft.Infusion;

//mods.thaumcraft.Infusion.removeRecipe(输出);
//mods.thaumcraft.Infusion.removeRecipe();
//mods.thaumcraft.Infusion.registerRecipe(配方名, 研究（选填）, 输出, 风险, 所需源质[xxx,xxx], 主物品, 次物品[xxx,xxx] );
//mods.thaumcraft.Infusion.registerRecipe("**", "**", **, **, [**], **, [**]);
//mods.thaumcraft.Infusion.registerRecipe("", "", , , [], , []);
/*
mods.thaumcraft.Infusion.registerRecipe(
    "", 
    "", 
    , 
    , 
    [], 
    , 
    []
);
*/

// 渗透附魔台
mods.thaumcraft.Infusion.registerRecipe(
    "thaumictinkerer.research.enchanter", 
    "TT_ENCHANTER", 
    <thaumictinkerer:osmotic_enchanter>, 
    8, 
    [<aspect:praecantatio> * 255, <aspect:alienis> * 60, <aspect:potentia> * 60, <aspect:vacuos> * 45, <aspect:cognitio> * 30], 
    <minecraft:enchanting_table>, 
    [<thaumcraft:ingot>, <thaumcraft:ingot>, <minecraft:obsidian>, <minecraft:obsidian>, <minecraft:obsidian>, <minecraft:obsidian>, <minecraft:obsidian>, <eplus:decorative_book>]
);

// 高级附魔台
mods.thaumcraft.Infusion.registerRecipe(
    "eplus:advanced_table", 
    "", 
    <eplus:advanced_table>, 
    9, 
    [<aspect:gula> * 150, <aspect:desiderium> * 250, <aspect:praecantatio> * 200, <aspect:instrumentum> * 100, <aspect:draco> * 50, <aspect:permutatio> * 500], 
    <thaumictinkerer:osmotic_enchanter>, 
    [<botania:storage:4>, <minecraft:writable_book>, <minecraft:dragon_breath>, <botania:storage:4>, <appliedenergistics2:material:47>, <thaumictinkerer:kamiresource:2>, 
     <botania:storage:4>, <minecraft:writable_book>, <minecraft:dragon_breath>, <botania:storage:4>, <appliedenergistics2:material:47>, <thaumictinkerer:kamiresource:2>]
);

//创造源质罐子
mods.thaumcraft.Infusion.registerRecipe(
    "thaumicwonderscreativeessentiajar", 
    "TAR_SHADOW_ENCHANTER", 
    <thaumicwonders:creative_essentia_jar>, 
    16, 
    [<aspect:infernum> * 3000 , <aspect:invidia>  * 6000, <aspect:ira> * 6000, <aspect:luxuria> * 6000 , <aspect:superbia> *6000 , <aspect:desidia> * 6000 , <aspect:gula> * 6000 , <aspect:infernus> * 3000 , <aspect:aversio> * 800 , <aspect:praemunio> * 400 , <aspect:humanus> * 1200 , <aspect:desiderium> * 3600 , <aspect:fames> * 200 , <aspect:vinculum> * 1 , <aspect:praecantatio> * 24000 , <aspect:auram> * 24000], 
    <thaumadditions:jar_mithminite>, 
    [<thaumicenergistics:essentia_component_64k>,<thaumcraft:causality_collapser>,<avaritia:resource:6>,<ecoaeextension:estorage_cell_item_256m>,<ecoaeextension:estorage_cell_fluid_256m>,<ecoaeextension:estorage_cell_gas_256m>,<cookingforblockheads:sink>,<thaumicenergistics:essentia_component_64k>,<thaumcraft:causality_collapser>,<avaritia:resource:6>,<ecoaeextension:estorage_cell_item_256m>,<ecoaeextension:estorage_cell_fluid_256m>,<ecoaeextension:estorage_cell_gas_256m>,<cookingforblockheads:sink>]
);

//创造ME源质元件
mods.thaumcraft.Infusion.registerRecipe(
    "thaumicenergistics:essentiacellcreative", 
    "", 
    <thaumicenergistics:essentia_cell_creative>, 
    4, 
    [<aspect:aer> * 800 , <aspect:ordo> * 800 , <aspect:ignis> * 800 , <aspect:perditio> * 800 , <aspect:terra> * 800 , <aspect:aqua> * 800], 
    <appliedenergistics2:creative_energy_cell>, 
    [<thaumicenergistics:essentia_cell_64k>,<thaumicwonders:creative_essentia_jar>,<avaritia:block_resource:1>,
    <thaumicenergistics:essentia_cell_64k>,<thaumicwonders:creative_essentia_jar>,<avaritia:block_resource:1>,
    <thaumicenergistics:essentia_cell_64k>,<thaumicwonders:creative_essentia_jar>,<avaritia:block_resource:1>,
    <thaumicenergistics:essentia_cell_64k>,<thaumicwonders:creative_essentia_jar>,<avaritia:block_resource:1>,]
);

//先进救援单元
mods.thaumcraft.Infusion.registerRecipe(
    "moremekasuitmodulesmoduleadvancedinterceptionsystemunit", 
    "", 
    <moremekasuitmodules:module_advanced_interception_system_unit>, 
    8, 
    [<aspect:victus> * 16777216,<aspect:praemunio> * 16777216,<aspect:vitreus> * 16777216,<aspect:vitium> * 16777216,<aspect:desiderium> * 16777216,<aspect:superbia> * 16777216,<aspect:draco> * 16777216,<aspect:desidia> * 16777216,<aspect:exanimis> * 16777216], 
    <mekanism:modulebase>, 
    [<moremekasuitmodules:module_emergency_rescue_unit>,<twilightforest:charm_of_life_2>,<moremekasuitmodules:module_emergency_rescue_unit>,<twilightforest:charm_of_life_2>,<moremekasuitmodules:module_emergency_rescue_unit>,<twilightforest:charm_of_life_2>,<moremekasuitmodules:module_emergency_rescue_unit>,<twilightforest:charm_of_life_2>,<moremekasuitmodules:module_emergency_rescue_unit>,<twilightforest:charm_of_life_2>,<thaumicconcilium:ring_of_blustering_light>,<redstonearsenal:tool.shield_flux>,<extrabotany:silenteternity>,<more_avaritia:compressned_infinity_block>
    ]
);

//无限能量单元
mods.thaumcraft.Infusion.registerRecipe(
    "moremekasuitmodulesmoduleinfiniteenergysupplyunit", 
    "", 
    <moremekasuitmodules:module_infinite_energy_supply_unit>, 
    8, 
    [<aspect:metallum> * 16777216,<aspect:potentia> * 16777216,<aspect:perditio> * 16777216,<aspect:corpus> * 16777216,<aspect:gula> * 16777216,<aspect:machina> * 16777216,<aspect:draco> * 16777216,<aspect:spiritus> * 16777216,<aspect:ira> * 16777216], 
    <mekanism:modulebase>, 
    [
    <super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<super_solar_panels:machines:5>,<advanced_solar_panels:machines:1>
    ]
);

//创造光环单元
mods.thaumcraft.Infusion.registerRecipe(
    "moremekasuitmodulesmodulecreativebandofauraunit", 
    "", 
    <moremekasuitmodules:module_creative_band_of_aura_unit>, 
    8, 
    [<aspect:praecantatio> * 16777216,<aspect:potentia> * 16777216,<aspect:ignis> * 16777216,<aspect:herba> * 16777216,<aspect:imperium> * 16777216,<aspect:fabrico> * 16777216,<aspect:invidia> * 16777216,<aspect:aversio> * 16777216,<aspect:luxuria> * 16777216], 
    <mekanism:modulebase>, 
    [
    <extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<extrabotany:mastermanaring>.withTag({mana: 2147483646}),<botaniverse:spark_asgard>,<botania:specialflower>.withTag({type: "asgardandelion_tier_one"}),<extrabotany:quantummanabuffer>,<forgotten_relics:arcanum>,<botaniverse:morespreader:3>
    ]
);

//天雷宝珠
mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmlightningorb", 
    "", 
    <ancientspellcraft:charm_lightning_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<thaumcraft:elemental_sword>,<moretcon:gemelectarite>,<environmentaltech:lightning_rod>,<ancientspellcraft:astral_diamond_charged>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmiceorb", 
    "", 
    <ancientspellcraft:charm_ice_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<thermalfoundation:material:1025>,<twilightforest:alpha_fur>,<minecraft:diamond>,<forestry:crafting_material:5>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmearthorb", 
    "", 
    <ancientspellcraft:charm_earth_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<extrabotany:terrasteelhammer>,<botania:terrapick>,<botania:terraformrod>,<thermalfoundation:material:2053>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmhealingorb", 
    "", 
    <ancientspellcraft:charm_healing_orb>,
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<astralsorcery:itemusabledust>,<minecraft:fermented_spider_eye>,<astralsorcery:itemusabledust:1>,<randomthings:stableenderpearl>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmnecromancyorb", 
    "", 
    <ancientspellcraft:charm_necromancy_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<botania:virus>,<botania:virus:1>,<deepmoblearning:glitch_heart>,<thaumicbases:thauminite_ingot>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmfireorb", 
    "", 
    <ancientspellcraft:charm_fire_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<thermalfoundation:material:1024>,<minecraft:fire_charge>,<ebwizardry:firebomb>,<astralsorcery:itemcoloredlens>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "ancientspellcraftcharmsorceryorb", 
    "", 
    <ancientspellcraft:charm_sorcery_orb>, 
    6, 
    [], 
    <extrabotany:natureorb>,
    [
<astralsorcery:itemgrapplewand>,<extrabotany:lens>,<extrabotany:manasteelhammer>,<taiga:meteoritecobble_block>
    ]
);

mods.thaumcraft.Infusion.registerRecipe(
    "packagedthaumicarcanecrafter", 
    "PACKAGEDTHAUMIC_ARCANECRAFTER", 
    <packagedthaumic:arcane_crafter>, 
    4, 
    [<aspect:fabrico> * 25,<aspect:machina> * 25,<aspect:praecantatio> * 10,<aspect:auram> * 5], 
    <thaumicenergistics:arcane_assembler>, 
    [<ore:plateIron>,<thaumcraft:arcane_workbench_charger>,<ore:plateIron>,<thaumcraft:mechanism_simple>,<ore:plateBrass>,<packagedthaumic:thaumic_package_component>,<ore:plateBrass>,<thaumcraft:mechanism_simple>]
);

//元动输入仓
mods.thaumcraft.Infusion.registerRecipe(
    "modularmachineryblockimpetusproviderinput", 
    "", 
    <modularmachinery:blockimpetusproviderinput>, 
    6, 
    [<aspect:alkimia> * 200, <aspect:sonus> * 10, <aspect:vitium> * 600, <aspect:auram> * 200], 
    <thaumicaugmentation:impetus_drainer>, 
    [<thaumicaugmentation:material:5>,<thaumcraft:stone_eldritch_tile>,<thaumicaugmentation:impetus_relay>,<thaumcraft:ingot:1>,<thaumicaugmentation:impetus_relay>,<thaumcraft:stone_eldritch_tile>]
);

//元动输出仓
mods.thaumcraft.Infusion.registerRecipe(
    "modularmachineryblockimpetusprovideroutput", 
    "", 
    <modularmachinery:blockimpetusprovideroutput>, 
    6, 
    [<aspect:alkimia> * 200, <aspect:sonus> * 10, <aspect:vitium> * 600, <aspect:auram> * 200], 
    <thaumicaugmentation:impetus_diffuser>, 
    [<thaumicaugmentation:material:5>,<thaumcraft:stone_eldritch_tile>,<thaumicaugmentation:impetus_relay>,<thaumcraft:ingot:1>,<thaumicaugmentation:impetus_relay>,<thaumcraft:stone_eldritch_tile>]
);

//泰拉凝聚板
mods.thaumcraft.Infusion.registerRecipe(
    "botaniaterraplate", 
    "", 
    <botania:terraplate>, 
    0, 
    [<aspect:aqua> * 10,<aspect:ignis> * 10,<aspect:terra> * 10,<aspect:aer> *10], 
    <botania:storage>,
    [<minecraft:lapis_block>,<minecraft:lapis_block>,<minecraft:lapis_block>,<botania:rune>,<botania:rune:1>,<botania:rune:3>,<botania:rune:2>,<botania:rune:8>]
);

//自然水晶
mods.thaumcraft.Infusion.registerRecipe(
    "botaniapylon1", 
    "", 
    <botania:pylon:1>, 
    0, 
    [<aspect:terra> * 100], 
    <botania:pylon>, 
    [<botania:livingwood>,<botania:manaresource:4>,<botania:manaresource:18>,<botania:livingwood>,<botania:manaresource:4>,<botania:manaresource:18>,<botania:livingwood>,<botania:manaresource:4>,<botania:manaresource:18>,<botania:livingwood>,<botania:manaresource:4>,<botania:manaresource:18>]
);