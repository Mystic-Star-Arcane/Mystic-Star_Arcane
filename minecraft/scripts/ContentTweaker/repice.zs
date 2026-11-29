// 泡沫沙子混合物
recipes.addShaped(<contenttweaker:cf_powder_fix_sand> * 8, [[<ore:sand>, <ore:sand>, <ore:sand>], [<ore:sand>, <ic2:crafting:25>, <ore:sand>],[<ore:sand>, <ore:sand>, <ore:sand>]]);

// 甘蔗块
recipes.addShaped(<contenttweaker:reedblock:0> * 1, [[<minecraft:reeds>, <minecraft:reeds>, <minecraft:reeds>], [<minecraft:reeds>, <minecraft:reeds>, <minecraft:reeds>],[<minecraft:reeds>, <minecraft:reeds>, <minecraft:reeds>]]);

//奥利哈钢粒
recipes.addShapeless("contenttweakerorichalcosnugget", <contenttweaker:orichalcos_nugget> * 9, [
    <extrabotany:material:1>
]);

// 空的防辐射罐子
recipes.addShaped(<contenttweaker:empty_defense_radiation_canister> * 1, [[<ic2:plate:14>, <mekanism:hdpe_sheet>, <ic2:plate:14>], [<ic2:plate:14>, <mekanism:reinforcedalloy>, <ic2:plate:14>],[<ic2:plate:14>, <mekanism:hdpe_sheet>, <ic2:plate:14>]]);

// 裂变燃料组件
recipes.addShaped(<contenttweaker:fission_fuel_assembly:0> * 1, [[<nuclearcraft:heat_exchanger_casing>,<mekanism:controlcircuit:4>,<nuclearcraft:heat_exchanger_casing>],[<nuclearcraft:heat_exchanger_casing>,<mekanismgenerators:generator2:2>,<nuclearcraft:heat_exchanger_casing>],[<nuclearcraft:heat_exchanger_casing>,<mekanism:controlcircuit:4>,<nuclearcraft:heat_exchanger_casing>]]);

// 空燃料棒控制组件
recipes.addShaped(<contenttweaker:null_control_rod_assembly:0> * 1, [[<mekanism:basicblock:8>,<mekanismgenerators:generator2:3>,<mekanism:basicblock:8>],[<mekanism:controlcircuit:4>,<thermaldynamics:duct_64:3>,<mekanism:controlcircuit:4>],[<mekanism:controlcircuit:4>,<thermaldynamics:duct_64:3>,<mekanism:controlcircuit:4>]]);

// 裂变反应堆外壳
recipes.addShaped(<contenttweaker:fission_reactor_casing:0> * 1, [[<mekanism:controlcircuit:4>,<ic2:crafting:3>,<mekanism:controlcircuit:4>],[<mekanism:ingot>,<mekanismgenerators:generator2>,<mekanism:ingot>],[<mekanism:controlcircuit:4>,<ic2:crafting:3>,<mekanism:controlcircuit:4>]]);

// 种子弯刀
recipes.addShaped(<contenttweaker:seedler> * 1, [[null, <forestry:decaying_wheat>, <botania:manaresource:18>], [<botania:manaresource:18>, <minecraft:wheat_seeds>, <forestry:decaying_wheat>],[<minecraft:wheat>, <botania:manaresource:18>, null]]);

//印记催化剂
recipes.addShaped(<contenttweaker:imprint_catalyst>,[[<botania:livingrock>,<thermalexpansion:augment:704>,<botania:livingrock>],[<botania:manaresource:7>,<botania:alchemycatalyst>,<botania:manaresource:7>],[<botania:livingrock>,<extrabotany:material:1>,<botania:livingrock>]]);

//众神升级套件
recipes.addShapeless("contenttweakergodupgradeincremental", <contenttweaker:godupgradeincremental>,[
    <contenttweaker:nilfheimupgradeincremental>,<contenttweaker:muspelheimupgradeincremental>,<contenttweaker:alfheimupgradeincremental>,<contenttweaker:asgardupgradeincremental>
]);

//符文升级套件
recipes.addShapeless("contenttweakernilfheimupgradeincremental",<contenttweaker:nilfheimupgradeincremental>,[<thermalfoundation:upgrade>,<contenttweaker:nilfheimupgrade>]);

recipes.addShapeless("contenttweakermuspelheimupgradeincremental",<contenttweaker:muspelheimupgradeincremental>,[<thermalfoundation:upgrade:1>,<contenttweaker:muspelheimupgrade>]);

recipes.addShapeless("contenttweakeralfheimupgradeincremental",<contenttweaker:alfheimupgradeincremental>,[<thermalfoundation:upgrade:2>,<contenttweaker:alfheimupgrade>]);

recipes.addShapeless("contenttweakerasgardupgradeincremental",<contenttweaker:asgardupgradeincremental>,[<thermalfoundation:upgrade:3>,<contenttweaker:asgardupgrade>]);

//辐射洗涤
recipes.addShapeless(<contenttweaker:radiation_cleaner>,[<modularmachineryaddons:radiationsponge>]);

//无尽之泪
recipes.addShapeless(<contenttweaker:infinity_nugget>* 9,[<avaritia:resource:6>]);

//拉普达碎片
recipes.addShaped(<contenttweaker:laputa_fragment>,[[null,<botania:miniisland:*>,<contenttweaker:rune_aevitas>],[<minecraft:prismarine_shard>,<contenttweaker:rune_vicio>,<minecraft:prismarine_shard>],[<contenttweaker:rune_evorsio>,null,null]]);

//精细切割机
recipes.addShaped(<contenttweaker:precision_cutting_machine>,[[<thermalfoundation:material:657>,<astralsorcery:itemcraftingcomponent:1>,null],[<mekanism:ingot>,<thermalinnovation:saw:4>,null],[null,<tconstruct:large_plate>.withTag({Material: "hard_carbon"}),<ic2:crafting:4>]]);
recipes.addShapeless("contenttweaker_precision_cutting_machine1",<contenttweaker:precision_cutting_machine>,
[<contenttweaker:precision_cutting_machine:*>.onlyDamaged().marked("p"),<thermalfoundation:material:657>],
function(out, ins, cInfo){
    return ins.p.withDamage(max(0,ins.p.damage - 500));
},
null);
recipes.addShapeless("contenttweaker_precision_cutting_machine2",<contenttweaker:precision_cutting_machine>,
[<contenttweaker:precision_cutting_machine:*>.onlyDamaged().marked("p"),<advanced_solar_panels:crafting:8>],
function(out, ins, cInfo){
    return ins.p.withDamage(max(0,ins.p.damage - 4000));
},
null);

//精制裸玻
recipes.addShapeless(<contenttweaker:refined_bare_glass>* 3,[<contenttweaker:precision_cutting_machine:*>.transformDamage(),<appliedenergistics2:quartz_glass>]);

//玻璃纤维
recipes.addShapeless(<contenttweaker:fiberglass>,[<contenttweaker:precision_cutting_machine:*>.transformDamage(),<contenttweaker:refined_bare_glass>]);

//工程师螺丝刀
recipes.addShaped(<contenttweaker:engineers_screwdriver>,[[null,null,<immersiveengineering:material:1>],[null,<immersiveengineering:material:1>,null],[<tconstruct:tough_tool_rod>.withTag({Material: "treatedwood"}),null,null]]);
recipes.addShapeless("contenttweakerengineers_screwdriver",<contenttweaker:engineers_screwdriver>,
[<contenttweaker:engineers_screwdriver:*>.onlyDamaged().marked("p"),<immersiveengineering:material:1>],
function(out, ins, cInfo){
    return ins.p.withDamage(max(0,ins.p.damage - 400));
},
null);

//虚空传送器
recipes.addShaped(<contenttweaker:void_teleporter>,[[null,<minecraft:end_crystal>,null],[null,<mekanism:portableteleporter>,null],[<minecraft:obsidian>,<minecraft:obsidian>,<minecraft:obsidian>]]);

//救援平台
recipes.addShaped(<contenttweaker:rescue_platform>,[[<mekanism:teleportationcore>,<minecraft:glass>,<mekanism:teleportationcore>],[<minecraft:glass>,<botania:skydirtrod>,<minecraft:glass>],[<mekanism:teleportationcore>,<minecraft:glass>,<mekanism:teleportationcore>]]);

//穹顶平台
recipes.addShaped(<contenttweaker:dome_platform>,[[<minecraft:glass>,<minecraft:glass>,<minecraft:glass>],[null,<contenttweaker:laputa_fragment>,null]]);

//信封
recipes.addShaped(<contenttweaker:farewell_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<environmentaltech:modifier_strength>,<environmentaltech:modifier_strength>,<environmentaltech:modifier_strength>]]);
recipes.addShaped(<contenttweaker:calm_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<minecraft:leather>,<environmentaltech:modifier_saturation>,<minecraft:leather>]]);
recipes.addShaped(<contenttweaker:brave_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<minecraft:leather>,<environmentaltech:modifier_resistance>,<minecraft:leather>]]);
recipes.addShaped(<contenttweaker:hope_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<environmentaltech:modifier_regeneration>,<environmentaltech:modifier_regeneration>,<environmentaltech:modifier_regeneration>]]);
recipes.addShaped(<contenttweaker:inspire_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<environmentaltech:modifier_haste>,<minecraft:leather>,<environmentaltech:modifier_haste>]]);
recipes.addShaped(<contenttweaker:eager_letter>,[[<minecraft:string>,<minecraft:string>,<minecraft:string>],[<minecraft:paper>,<forestry:letters>,<minecraft:paper>],[<minecraft:leather>,<environmentaltech:modifier_speed>,<minecraft:leather>]]);

//基础工程块
recipes.addShaped(<contenttweaker:base_engineering_block>,[[<minecraft:iron_ingot>,<immersiveengineering:material:8>,<minecraft:iron_ingot>],[<thermalfoundation:material:131>,<minecraft:gold_nugget>,<thermalfoundation:material:323>],[<minecraft:iron_ingot>,<immersiveengineering:material:8>,<minecraft:iron_ingot>]]);

//未装配的电解核心
recipes.addShaped(<contenttweaker:unassembled_electrolytic_core>,[[<thermalfoundation:material:160>,<thermalfoundation:material:324>,<thermalfoundation:material:160>],[<immersiveengineering:material:23>,null,<immersiveengineering:material:23>],[<minecraft:gold_nugget>,null,<minecraft:gold_nugget>]]);

//电烙铁
recipes.addShaped(<contenttweaker:electric_soldering_iron>,[[<thermalfoundation:material:32>,<thermalfoundation:material:32>,null],[<minecraft:lever>,<immersiveengineering:material:1>,<immersiveengineering:wirecoil:5>],[<minecraft:redstone_block>,null,null]]);
recipes.addShapeless("contenttweakerelectric_soldering_iron_a",<contenttweaker:electric_soldering_iron>,
[<contenttweaker:electric_soldering_iron:*>.onlyDamaged().marked("p"),<minecraft:redstone>],
function(out, ins, cInfo){
    return ins.p.withDamage(max(0,ins.p.damage - 150));
},
null);
recipes.addShapeless("contenttweakerelectric_soldering_iron_b",<contenttweaker:electric_soldering_iron>,
[<contenttweaker:electric_soldering_iron:*>.onlyDamaged().marked("p"),<minecraft:redstone_block>],
function(out, ins, cInfo){
    return ins.p.withDamage(max(0,ins.p.damage - 1350));
},
null);

//工程师工具箱
recipes.addShaped(<contenttweaker:enginee_s_toolbox>,[[<contenttweaker:electric_soldering_iron:*>.noReturn(),<tconstruct:bow_string>.withTag({Material: "string"}),<contenttweaker:engineers_screwdriver:*>.noReturn()],[<immersiveengineering:treated_wood:*>,<thermalexpansion:augment:401>,<immersiveengineering:treated_wood:*>],[<immersiveengineering:tool>.noReturn(),<immersiveengineering:treated_wood:*>,<immersiveengineering:tool:1>.noReturn()]]);

//
recipes.addShaped(<contenttweaker:burning_resentment>,[[<farmers_future_delight:weeping_vines>],[<thaumcraft:phial>],[<minecraft:soul_sand>]]);