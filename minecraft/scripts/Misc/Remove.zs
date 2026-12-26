#loader crafttweaker reloadable

#priority -1

import crafttweaker.item.IItemStack;
import mods.thaumcraft.Crucible;
import mods.thaumcraft.Infusion;
import mods.thaumcraft.ArcaneWorkbench;
import mods.botania.RuneAltar;
import mods.thermalexpansion.Factorizer;
import mods.astralsorcery.LightTransmutation;
import mods.appliedenergistics2.Grinder;
import mods.thermalexpansion.Pulverizer;
import mods.ic2.Macerator;
import mods.mekanism.chemical.oxidizer;
import mods.tconstruct.Alloy;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.event.PlayerAnvilUpdateEvent;
import mods.botania.Apothecary;
import mods.botania.ManaInfusion;
import mods.nuclearcraft.Manufactory;
import mods.thermalexpansion.Compactor;
import mods.tconstruct.Melting;
import mods.nuclearcraft.Pressurizer;
import mods.immersiveengineering.MetalPress;
import mods.thermalexpansion.InductionSmelter;
import mods.nuclearcraft.IngotFormer;
import mods.astralsorcery.Altar;
import mods.immersiveengineering.ArcFurnace;
import mods.nuclearcraft.AlloyFurnace;
import mods.cogwork_bridge_crafts_additions.TeslaCoil;
import mods.cogwork_bridge_crafts_additions.RollingMill;

//合成
val recipeItems as IItemStack[] = [
    <appliedenergistics2:spatial_pylon>,
    <appliedenergistics2:spatial_storage_cell_128_cubed>,
    <appliedenergistics2:spatial_storage_cell_16_cubed>,
    <appliedenergistics2:spatial_storage_cell_2_cubed>,
    <appliedenergistics2:material:34>,
    <appliedenergistics2:material:33>,
    <appliedenergistics2:material:32>,
    <nae2:part>,
    <avaritia:extreme_crafting_table>,
    <botania:laputashard:*>,
    <botania:manabomb>,
    <botania:redstringcontainer>,
    <botania:lens:7>,
    <botania:lens:13>,
    <botania:specialflower>.withTag({type: "entropinnyum"}),
    <botania:blackholetalisman>,
    <botania:enderhand>,
    <immersiveengineering:toolbox>,
    <ic2:te:88>,
    <ic2:te:89>,
    <ic2:te:82>,
    <ic2:te:1>,
    <ic2:mining_laser>,
    <ic2:te:65>,
    <mekanism:basicblock:6>,
    <mekanism:anchorupgrade>,
    <mekanismgenerators:generator:13>,
    <mekanismgenerators:generator:12>,
    <mekanismgenerators:generator:11>,
    <mekanismgenerators:generator:10>,
    <mekanismgenerators:generator:8>,
    <mekanism:transmitter:3>,
    <mekanism:machineblock:15>,
    <mekanism:mekasuit_helmet>,
    <mekanism:mekasuit_bodyarmor>,
    <mekanism:mekasuit_pants>,
    <mekanism:mekasuit_boots>,
    <mekanism:robit>,
    <modularmachinery:blockcontroller>,
    <modularmachinery:blockfactorycontroller>,
    <randomthings:enderanchor>,
    <tconstruct:throwball:1>,
    <twilightforest:uncrafting_table>,
    <mekanismgenerators:reactor:1>,
    <mekanismgenerators:reactor:2>,
    <mekanismgenerators:generator:7>,
    <mekanismgenerators:generator:9>,
    <mekanism:basicblock3:1>,
    <mekanism:basicblock2:0>,
    <mekanism:basicblock:15>,
    <avaritia:resource:1>,
    <super_solar_panels:crafting:9>,
    <extrabotany:manaliquefaction>,
    <ic2:te:63>,
    <ic2:te:62>,
    <ic2:te:52>,
    <mekanism:machineblock:4>,
    <mekanismgenerators:reactor:0>,
    <more_avaritia:compressed_neutron_ingot>,
    <eplus:table_upgrade>,
    <eplus:advanced_table>,
    <ae2stuff:wireless>,
    <immersivepetroleum:stone_decoration>,
    <deepmoblearning:simulation_chamber>,
    <deepmoblearning:extraction_chamber>,
    <thermalexpansion:cache>,
    <mekanism:module_geiger_unit>,
    <botania:terrasword>,
    <appliedenergistics2:material:39>,
    <ic2:dust:31>,
    <mekanism:machineblock2:15>,
    <mekanism:machineblock4:10>,
    <mekanism:machineblock2:1>,
    <mekanism:machineblock:13>,
    <super_solar_panels:crafting:15>,
    <extrabotany:excaliber>,
    <extrabotany:combatmaidhelm>,
    <extrabotany:combatmaidchest>,
    <extrabotany:combatmaidlegs>,
    <extrabotany:combatmaidboots>,
    <advanced_solar_panels:machines:4>,
    <advanced_solar_panels:machines>,
    <advanced_solar_panels:machines:3>,
    <advanced_solar_panels:machines:2>,
    <advanced_solar_panels:machines:5>,
    <super_solar_panels:machines:2>,
    <super_solar_panels:machines:3>,
    <super_solar_panels:machines:4>,
    <super_solar_panels:machines:5>,
    <betterbuilderswands:wandunbreakable:12>,
    <modularmachinery:blockinputbus:*>,
    <modularmachinery:blockfluidinputhatch:*>,
    <modularmachinery:blockenergyinputhatch:*>,
    <modularmachinery:blockoutputbus:*>,
    <modularmachinery:blockfluidoutputhatch:*>,
    <modularmachinery:blockenergyoutputhatch:*>,
    <environmentaltech:nano_cont_personal_6>,
    <environmentaltech:nano_cont_ranged_6>,
    <opencomputers:upgrade:4>,
    <environmentaltech:void_ore_miner_cont_1>,
    <environmentaltech:void_ore_miner_cont_2>,
    <environmentaltech:void_ore_miner_cont_3>,
    <environmentaltech:void_ore_miner_cont_4>,
    <environmentaltech:void_ore_miner_cont_5>,
    <environmentaltech:void_ore_miner_cont_6>,
    <deepmoblearning:data_model_twilight_darkwood>,
    <deepmoblearning:data_model_tinker_slime>,
    <deepmoblearning:data_model_guardianofgaia>,
    <deepmoblearning:data_model_animals>,
    <deepmoblearning:data_model_blaze>,
    <deepmoblearning:data_model_creeper>,
    <deepmoblearning:data_model_dragon>,
    <deepmoblearning:data_model_enderman>,
    <deepmoblearning:data_model_ghast>,
    <deepmoblearning:data_model_guardian>,
    <deepmoblearning:data_model_shulker>,
    <deepmoblearning:data_model_skeleton>,
    <deepmoblearning:data_model_slime>,
    <deepmoblearning:data_model_spider>,
    <deepmoblearning:data_model_witch>,
    <deepmoblearning:data_model_wither>,
    <deepmoblearning:data_model_wither_skeleton>,
    <deepmoblearning:data_model_zombie>,
    <deepmoblearning:data_model_thermal_elemental>,
    <deepmoblearning:data_model_twilight_forest>,
    <deepmoblearning:data_model_twilight_swamp>,
    <deepmoblearning:data_model_twilight_glacier>,
    <mekanismmultiblockmachine:largewindgenerator>,
    <mekanismmultiblockmachine:laserlenses>,
    <botaniverse:morepool:*>,
    <mekanism:basicblock2:1>,
    <mekanism:basicblock2:2>,
    <mekanism:basicblock2:3>,
    <mekanism:basicblock2:4>,
    <mekanism:module_energy_unit>,
    <mekanism:meka_tool>,
    <mekceumoremachine:largemachineryupgradecomponents>,
    <cookingforblockheads:sink>,
    <deepmoblearning:data_model_blank>,
    <appliedenergistics2:spatial_io_port>,
    <minecraft:nether_wart>,
    <botania:floatingspecialflower>.withTag({type: "entropinnyum"}),
    <torchmaster:mega_torch>,
    <thermalexpansion:device:10>,
    <botania:flighttiara>,
    <mekceumoremachine:tierchemicaloxidizer:*>,
    <mekceumoremachine:tierchemicalwasher>,
    <mekceumoremachine:tierchemicaldissolutionchamber:*>,
    <mekceumoremachine:wirelesscharging>,
    <mekceumoremachine:wirelessenergy>,
    <mekceumoremachine:tierchemicaldissolutionchamber>,
    <mekceumoremachine:tierchemicaloxidizer>,
    <extendedae:infinity_cell>,
    <mekanism:basicblock:8>,
    <nae2:gas_storage_cell_void>,
    <nae2:storage_cell_void>,
    <nae2:fluid_storage_cell_void>,
    <mekanismgenerators:generator:6>,
    <ic2:te:11>,
    <mekanism:transmitter:5>,
    <botania:spreader:2>,
    <botania:spreader:3>,
    <botaniverse:morespreader:*>,
    <nae2:upgrade>,
    <mekanism:speedupgrade>,
    <mekanism:energyupgrade>,
    <ic2:upgrade>,
    <ic2:upgrade:2>,
    <nuclearcraft:upgrade>,
    <nuclearcraft:upgrade:1>,
    <modularrouters:upgrade:1>,
    <thermalexpansion:augment:128>,
    <thaumcraft:plate>,
    <nuclearcraft:bin>,
    <avaritia:compressed_crafting_table>,
    <avaritia:double_compressed_crafting_table>,
    <mekeng:portable_gas_cell>,
    <appliedenergistics2:inscriber>,
    <immersiveengineering:wooden_device0:2>,
    <mekanism:machineblock:8>,
    <opencomputers:material:2>,
    <threng:material:4>,
    <mekanism:machineblock>,
    <ic2:crafting:1>,
    <immersiveengineering:metal_decoration0:4>,
    <thermalexpansion:frame>,
    <botania:terraplate>,
    <botania:alfheimportal>,
    <botania:pylon:1>,
    <botania:altar>,
    <immersiveengineering:metal_decoration0:5>,
    <extrabotany:material:9>,
    <extrabotany:material:6>,
    <botania:pylon:2>,
    <mekanism:transmitter:4>,
    <mekceumoremachine:voidmineralgenerator>,
    <mekanismgenerators:generator2>,
    <mekanismgenerators:generator2:2>,
    <mekanismgenerators:generator2:3>,
    <mekanism:machineblock4:14>,
    <botania:specialflower>.withTag({type: "asgardandelion_tier_one"}),
    <botania:floatingspecialflower>.withTag({type: "asgardandelion_tier_one"}),
    <rftools:spawner>,
    <botania:floatingspecialflower>.withTag({type: "loonium"}),
    <toolbelt:belt>,
    <toolbelt:pouch>,
    <appliedenergistics2:part:140>,
    <appliedenergistics2:part:16>,
    <forestry:fabricator>,
    <tfstorage:tf_chest>,
    <tfstorage:tf_chest:1>,
    <tfstorage:tf_chest:2>,
    <tfstorage:tf_chest:3>,
    <tfstorage:tfbag>,
    <tfstorage:tfbag:1>,
    <tfstorage:tfunit>,
    <tfstorage:tfunit:1>,
    <tfstorage:tfunit:2>,
    <tfstorage:tfunit:3>,
    <tfstorage:sycore>,
    <tfstorage:edcore>,
    <tfstorage:tfcore>,
    <simplevoidworld:portal>,
    <extrabotany:masterhandbag>,
    <ae2stuff:wireless:1>,
    <ae2stuff:wireless:2>,
    <ae2stuff:wireless:3>,
    <ae2stuff:wireless:4>,
    <ae2stuff:wireless:5>,
    <ae2stuff:wireless:6>,
    <ae2stuff:wireless:7>,
    <ae2stuff:wireless:8>,
    <ae2stuff:wireless:9>,
    <ae2stuff:wireless:10>,
    <ae2stuff:wireless:11>,
    <ae2stuff:wireless:12>,
    <ae2stuff:wireless:13>,
    <ae2stuff:wireless:14>,
    <ae2stuff:wireless:15>,
    <ae2stuff:wireless:16>,
    <ae2stuff:wireless_hub:1>,
    <ae2stuff:wireless_hub:2>,
    <ae2stuff:wireless_hub:3>,
    <ae2stuff:wireless_hub:4>,
    <ae2stuff:wireless_hub:5>,
    <ae2stuff:wireless_hub:6>,
    <ae2stuff:wireless_hub:7>,
    <ae2stuff:wireless_hub:8>,
    <ae2stuff:wireless_hub:9>,
    <ae2stuff:wireless_hub:10>,
    <ae2stuff:wireless_hub:11>,
    <ae2stuff:wireless_hub:12>,
    <ae2stuff:wireless_hub:13>,
    <ae2stuff:wireless_hub:14>,
    <ae2stuff:wireless_hub:15>,
    <ae2stuff:wireless_hub:16>,
    <mekanism:module_gravitational_modulating_unit>,
    <mekanism:module_charge_distribution_unit>,
    <mekanism:module_charge_distribution_unit>,
    <minecraft:stone_sword>,
    <minecraft:stone_shovel>,
    <minecraft:stone_pickaxe>,
    <minecraft:stone_axe>,
    <minecraft:stone_hoe>,
    <minecraft:furnace>,
    <immersiveengineering:material:8>,
    <mekanism:electrolyticcore>,
    <appliedenergistics2:material:40>,
    <redstonearsenal:material:96>,
    <thermalfoundation:material:23>,
    <thermalfoundation:material:24>,
    <thermalfoundation:material:25>,
    <thermalfoundation:material:26>,
    <thermalfoundation:material:27>,
    <thermalfoundation:material:256>,
    <thermalfoundation:material:257>,
    <thermalfoundation:material:258>,
    <thermalfoundation:material:259>,
    <thermalfoundation:material:260>,
    <thermalfoundation:material:261>,
    <thermalfoundation:material:262>,
    <thermalfoundation:material:263>,
    <thermalfoundation:material:264>,
    <thermalfoundation:material:288>,
    <thermalfoundation:material:289>,
    <thermalfoundation:material:290>,
    <thermalfoundation:material:291>,
    <thermalfoundation:material:292>,
    <thermalfoundation:material:293>,
    <thermalfoundation:material:294>,
    <thermalfoundation:material:295>,
    <tconevo:metal:24>,
    <tconevo:metal:39>,
    <tconevo:metal:44>,
    <mekanism:machineblock4>,
    <mekanism:mekafishingrod>,
    <forestry:gear_tin>,
    <forestry:gear_copper>,
    <forestry:gear_bronze>,
    <thermalexpansion:augment:337>,
    <immersiveengineering:material:1>,
    <immersiveengineering:material:2>,
    <immersiveengineering:material:3>,
    <minecraft:piston>,
    <ic2:te:3>,
    <immersiveengineering:metal_device1:2>,
    <ic2:te:4>,
    <ic2:te:5>,
    <ic2:te:10>,
    <mekanismgenerators:generator>,
    <mekanismgenerators:generator:1>,
    <mekanismgenerators:generator:3>,
    <mekanismgenerators:generator:4>,
    <forestry:ingot_bronze>,
    <thaumcraft:plate:1>,
    <thermalfoundation:tome_lexicon>,
    <mekanism:machineblock3:3>,
    <thermalexpansion:device:7>,
    <thermalfoundation:glass:3>,
    <thermalfoundation:material:515>,
    <appliedenergistics2:quartz_glass>,
    <appliedenergistics2:sky_compass>,
    <appliedenergistics2:crank>,
    <ic2:te:44>,
    <mekanism:machineblock:10>,
    <nuclearcraft:part:4>,
    <nuclearcraft:part>,
    <thermalfoundation:material:513>,
    <thermalfoundation:material:514>,
    <ic2:crafting:5>,
    <botania_applie:mana_storage_component_1k>,
    <flux_applied:flux_storage_component_1k>,
    <advanced_botany:blockabspreader>,
    <mekeng:gas_core_1k>,
    <ic2:te:66>,
    <ic2:te:67>,
    <appliedenergistics2:molecular_assembler>,
    <energizexp:xpconv_basic>,
    <energizexp:xpconv_advanced>,
    <energizexp:xpconv_elite>,
    <ae2fc:fluid_assembler>,
    <appliedenergistics2:material:54>,
    <mekanism_extras:absolute_bin>,
    <mekanism_extras:supreme_bin>,
    <mekanism_extras:cosmic_bin>,
    <mekanism_extras:infinite_bin>,
    <mekanism_extras:absolute_logistical_transporter>,
    <mekanism_extras:supreme_logistical_transporter>,
    <mekanism_extras:cosmic_logistical_transporter>,
    <mekanism_extras:infinite_logistical_transporter>,
    <super_solar_panels:crafting:6>,
    <extrabotany:material:9>,
    <mythicbotany:alfsteel_sword>,
    <mythicbotany:alfsteel_axe>,
    <mythicbotany:alfsteel_pick>,
    <mythicbotany:mana_ring_greatest>,
    <mythicbotany:alfsteel_helmet>,
    <mythicbotany:alfsteel_chestplate>,
    <mythicbotany:alfsteel_leggings>,
    <mythicbotany:alfsteel_boots>,
    <mythicbotany:aura_ring_greatest>,
    <advanced_solar_panels:crafting:3>,
    <tconstruct:soil>,
    <opencomputers:cable>,
    <immersiveengineering:material:20>,
    <immersiveengineering:material:21>,
    <cogworkbridge:andesite_scaffolding>,
    <cogworkbridge:brass_scaffolding>,
    <cogworkbridge:copper_scaffolding>,
];

for recipeItem in recipeItems {
recipes.remove(recipeItem);
}

val removeShapeditem as IItemStack[] = [
<appliedenergistics2:storage_cell_1k>,
<appliedenergistics2:storage_cell_4k>,
<appliedenergistics2:storage_cell_16k>,
<appliedenergistics2:storage_cell_64k>,
<appliedenergistics2:fluid_storage_cell_1k>,
<appliedenergistics2:fluid_storage_cell_4k>,
<appliedenergistics2:fluid_storage_cell_16k>,
<appliedenergistics2:fluid_storage_cell_64k>,
<botania_applie:mana_storage_cell_1k>,
<botania_applie:mana_storage_cell_4k>,
<botania_applie:mana_storage_cell_16k>,
<botania_applie:mana_storage_cell_64k>,
<botania_applie:mana_storage_cell_256k>,
<botania_applie:mana_storage_cell_1m>,
<botania_applie:mana_storage_cell_4m>,
<botania_applie:mana_storage_cell_16m>,
<botania_applie:mana_storage_cell_64m>,
<botania_applie:mana_storage_cell_256m>,
<botania_applie:mana_storage_cell_1g>,
<flux_applied:flux_storage_cell_1k>,
<flux_applied:flux_storage_cell_4k>,
<flux_applied:flux_storage_cell_16k>,
<flux_applied:flux_storage_cell_64k>,
<flux_applied:flux_storage_cell_256k>,
<flux_applied:flux_storage_cell_1m>,
<flux_applied:flux_storage_cell_4m>,
<flux_applied:flux_storage_cell_16m>,
<flux_applied:flux_storage_cell_64m>,
<flux_applied:flux_storage_cell_256m>,
<flux_applied:flux_storage_cell_1g>,
<mekeng:gas_cell_1k>,
<mekeng:gas_cell_4k>,
<mekeng:gas_cell_16k>,
<mekeng:gas_cell_64k>,
<nae2:storage_cell_256k>,
<nae2:storage_cell_1024k>,
<nae2:storage_cell_4096k>,
<nae2:storage_cell_16384k>,
<nae2:storage_cell_fluid_256k>,
<nae2:storage_cell_fluid_1024k>,
<nae2:storage_cell_fluid_4096k>,
<nae2:storage_cell_fluid_16384k>,
<nae2:storage_cell_gas_256k>,
<nae2:storage_cell_gas_1024k>,
<nae2:storage_cell_gas_4096k>,
<nae2:storage_cell_gas_16384k>,
<thaumicenergistics:essentia_cell_1k>,
<thaumicenergistics:essentia_cell_4k>,
<thaumicenergistics:essentia_cell_16k>,
<thaumicenergistics:essentia_cell_64k>,
];

for recipeItem in removeShapeditem {
recipes.removeShaped(recipeItem);
}

//坩埚
val TCrucible as IItemStack[] = [
    <thaumcraft:seal:2>,
    <thaumcraft:seal:3>,
    <thaumcraft:seal:6>,
    <thaumcraft:seal:7>,
    <thaumcraft:ingot:2>,
    <thaumadditions:vis_seeds/aer>,
    <thaumadditions:vis_seeds/terra>,
    <thaumadditions:vis_seeds/ignis>,
    <thaumadditions:vis_seeds/aqua>,
    <thaumadditions:vis_seeds/ordo>,
    <thaumadditions:vis_seeds/perditio>,
    <thaumadditions:vis_seeds/vacuos>,
    <thaumadditions:vis_seeds/lux>,
    <thaumadditions:vis_seeds/motus>,
    <thaumadditions:vis_seeds/gelum>,
    <thaumadditions:vis_seeds/vitreus>,
    <thaumadditions:vis_seeds/metallum>,
    <thaumadditions:vis_seeds/victus>,
    <thaumadditions:vis_seeds/mortuus>,
    <thaumadditions:vis_seeds/potentia>,
    <thaumadditions:vis_seeds/permutatio>,
    <thaumadditions:vis_seeds/praecantatio>,
    <thaumadditions:vis_seeds/auram>,
    <thaumadditions:vis_seeds/alkimia>,
    <thaumadditions:vis_seeds/vitium>,
    <thaumadditions:vis_seeds/tenebrae>,
    <thaumadditions:vis_seeds/alienis>,
    <thaumadditions:vis_seeds/volatus>,
    <thaumadditions:vis_seeds/herba>,
    <thaumadditions:vis_seeds/instrumentum>,
    <thaumadditions:vis_seeds/fabrico>,
    <thaumadditions:vis_seeds/machina>,
    <thaumadditions:vis_seeds/vinculum>,
    <thaumadditions:vis_seeds/spiritus>,
    <thaumadditions:vis_seeds/cognitio>,
    <thaumadditions:vis_seeds/sensus>,
    <thaumadditions:vis_seeds/aversio>,
    <thaumadditions:vis_seeds/praemunio>,
    <thaumadditions:vis_seeds/desiderium>,
    <thaumadditions:vis_seeds/exanimis>,
    <thaumadditions:vis_seeds/bestia>,
    <thaumadditions:vis_seeds/humanus>,
    <thaumadditions:vis_seeds/fames>,
    <thaumadditions:vis_seeds/corpus>,
    <thaumadditions:vis_seeds/invidia>,
    <thaumadditions:vis_seeds/gula>,
    <thaumadditions:vis_seeds/luxuria>,
    <thaumadditions:vis_seeds/infernus>,
    <thaumadditions:vis_seeds/superbia>,
    <thaumadditions:vis_seeds/desidia>,
    <thaumadditions:vis_seeds/ira>,
    <thaumadditions:vis_seeds/fluctus>,
    <thaumadditions:vis_seeds/sonus>,
    <thaumadditions:vis_seeds/exitium>,
    <thaumadditions:vis_seeds/caeles>,
    <thaumadditions:vis_seeds/draco>,
    <thaumadditions:vis_seeds/infernum>,
    <thaumadditions:vis_seeds/ventus>,
    <thaumadditions:vis_seeds/visum>,
    <thaumadditions:vis_seeds/imperium>,
];

for recipeItem in TCrucible {
mods.thaumcraft.Crucible.removeRecipe(recipeItem);
}
//注魔
val TCInfusion as IItemStack[] = [
    <thaumictinkerer:osmotic_enchanter>,
    <thaumadditions:entity_summoner>,
    <forbiddenmagicre:wrath_cage>,
    <packagedthaumic:arcane_crafter>,
];

for recipeItem in TCInfusion {
mods.thaumcraft.Infusion.removeRecipe(recipeItem);
}
//奥术合成
val TCArcaneWorkbench as IItemStack[] = [
    <thaumadditions:disenchant_fabric>,
    <thaumadditions:dawn_totem>,
    <thaumadditions:twilight_totem>,
    <thaumadditions:adaminite_smelter>,
    <thaumadditions:mithminite_smelter>,
    <thaumcraft:goggles>,
];

for recipeItem in TCArcaneWorkbench {
mods.thaumcraft.ArcaneWorkbench.removeRecipe(recipeItem);
}

//符文祭坛
val ra as IItemStack[] = [
    <extrabotany:firstfractal>,
    <extrabotany:allforone>,
    <extrabotany:material:1>,
];

for recipeItem in ra {
mods.botania.RuneAltar.removeRecipe(recipeItem);
}

//公式处理器 拆分
val cfen as IItemStack[] = [
];

for recipeItem in cfen {
mods.thermalexpansion.Factorizer.removeRecipeSplit(recipeItem);
}

//公式处理器 合并
val hebin as IItemStack[] = [
    <thaumcraft:metal_brass>,
];

for recipeItem in hebin {
mods.thermalexpansion.Factorizer.removeRecipeCombine(recipeItem);
}

//星辉转换
val xgzh as IItemStack[] = [
    <minecraft:soul_sand>,
];

for recipeItem in xgzh {
mods.astralsorcery.LightTransmutation.removeTransmutation(recipeItem, false);
}

//冶金灌注机
val yjgz as IItemStack[] = [
    <mekanism:otherdust:5>,
    <mekanism:controlcircuit>,
];

for recipeItem in yjgz {
mods.mekanism.infuser.removeRecipe(recipeItem);
}

//AE磨石
val gs as IItemStack[] = [
    <minecraft:ender_pearl>,
    <thaumcraft:ingot:2>
];

for recipeItem in gs {
Grinder.removeRecipe(recipeItem);
}

//热力 磨粉机
val tep as IItemStack[] = [
    <minecraft:ender_pearl>
];

for recipeItem in tep {
mods.thermalexpansion.Pulverizer.removeRecipe(recipeItem);
}

//无尽 终极合成台
val ecraft as IItemStack[] = [
<avaritia:resource:5>,
<avaritia:resource:6>,
<avaritia:infinity_helmet>,
<avaritia:infinity_chestplate>,
<avaritia:infinity_pants>,
<avaritia:infinity_boots>,
<more_avaritia:super_infinity_helmet>,
<more_avaritia:super_infinity_chestplate>,
<more_avaritia:super_infinity_pants>,
<more_avaritia:super_infinity_boots>,
<avaritia:neutronium_compressor>,
<avaritia:cosmic_meatballs>,
<avaritia:endest_pearl>,
<avaritia:ultimate_stew>,
<avaritia:neutron_collector>,
];

for recipeItem in ecraft {
mods.avaritia.ExtremeCrafting.remove(recipeItem);
}

//化学氧化机
mods.mekanism.chemical.oxidizer.removeRecipe(<gas:lithium>);

/*
匠魂-合金 输出
mods.tconstruct.Alloy.removeRecipe();
*/

mods.tconstruct.Alloy.removeRecipe(<liquid:liquidrunesteel>);

//原版-铁砧-升级
// ===================== 铁砧配方函数 =====================
function removeAnvilRecipe(
    left as IItemStack,
    right as IItemStack,
    output as IItemStack
) {
    events.onPlayerAnvilUpdate(function(event as PlayerAnvilUpdateEvent) {
        if (!isNull(event.leftItem) && !isNull(event.rightItem) && !isNull(event.outputItem) &&
            event.leftItem.definition.id == left.definition.id &&
            event.rightItem.definition.id == right.definition.id &&
            event.outputItem.definition.id == output.definition.id) {
            event.cancel();
        }
    });
}
//花药台

mods.botania.Apothecary.removeRecipe("entropinnyum");
mods.botania.Apothecary.removeRecipe("loonium");


//魔力灌注
val ManaInfusion as IItemStack[] = [
    <minecraft:redstone>*2,
    <minecraft:glowstone_dust>*2,
    <minecraft:quartz>*2,
    <minecraft:coal>*2,
    <minecraft:snowball>*2,
    <minecraft:netherrack>*2,
    <minecraft:leaves>*2,
    <minecraft:gravel>*2,
    <minecraft:soul_sand>*2,
    <minecraft:leaves:1>*2,
    <minecraft:leaves:2>*2,
    <minecraft:leaves:3>*2,
    <minecraft:tallgrass:1>*2,
    <minecraft:leaves2:1>*2,
    <minecraft:leaves2>*2,
    <minecraft:blaze_rod>*2,
];

for recipeItem in ManaInfusion{
mods.botania.ManaInfusion.removeRecipe(recipeItem);

}

//化学清洗机
//mods.mekanism.chemical.washer.removeRecipe();

//熔炉
val furnaceItems as IItemStack[] = [
    <thaumcraft:ingot:2>,
    <opencomputers:material:4>,
    <tconstruct:materials>,
    <nuclearcraft:ingot:8>,
    <ic2:crafting>,
];
for recipeItem in furnaceItems {
    furnace.remove(recipeItem);
}
//furnace.remove(output, input);
furnace.remove(<thermalfoundation:material:128>, <farmers_future_delight:raw_copper>);
furnace.remove(<ic2:ingot:2>, <farmers_future_delight:raw_copper>);
furnace.remove(<mekanism:ingot:5>, <farmers_future_delight:raw_copper>);
furnace.remove(<immersiveengineering:metal>, <farmers_future_delight:raw_copper>);
furnace.remove(<forestry:ingot_copper>, <farmers_future_delight:raw_copper>);
furnace.remove(<nuclearcraft:ingot>, <farmers_future_delight:raw_copper>);
furnace.remove(<minecraft:iron_ingot>, <farmers_future_delight:raw_iron>);
furnace.remove(<minecraft:gold_ingot>, <farmers_future_delight:raw_gold>);
//有机农场
val organicfarmitem as IItemStack[] = [
    <minecraft:wheat_seeds>
];
for recipeItem in organicfarmitem {
    mods.mekanism.organicfarm.removeRecipe(recipeItem);
}


//小制造机（输入）
val Manufactoryin as IItemStack[] = [
    <thermalfoundation:material:768>,
];
for recipeItem in Manufactoryin {
    mods.nuclearcraft.Manufactory.removeRecipeWithInput(recipeItem);
}


//匠魂-浇筑台
val Casting1 as IItemStack[] = [
    <nuclearcraft:ingot:8>,
];

for recipeItem in Casting1{
    mods.tconstruct.Casting.removeTableRecipe(recipeItem);
}
mods.tconstruct.Casting.removeBasinRecipe(<nuclearcraft:ingot:8>, <liquid:coal>);

//匠魂-融化
//mods.tconstruct.Melting.removeRecipe(,);


//热力膨胀 压缩机
val Compactor as IItemStack[] = [
];

for recipeItem in Compactor{
    mods.thermalexpansion.Compactor.removeStorageRecipe(recipeItem);
}


//核电 压缩机 output
val Pressurizer as IItemStack[] = [
];

for recipeItem in Pressurizer{
    mods.nuclearcraft.Pressurizer.removeRecipeWithOutput(recipeItem);
}


//沉浸 金属冲压机
val Metal_Press as IItemStack[] = [
    <thaumcraft:plate>
];

for recipeItem in Metal_Press{
    mods.immersiveengineering.MetalPress.removeRecipe(recipeItem);
}


//应用能源2 ae2 压印器
/*
val Inscriber as IItemStack[] = [

];

for recipeItem in Inscriber{
    Inscriber.removeRecipe(recipeItem);
}
*/

//热力膨胀 te 感应炉
/*
mods.thermalexpansion.InductionSmelter.removeRecipe(, );
mods.thermalexpansion.InductionSmelter.removeRecipe(输入1, 输入2);
*/

mods.thermalexpansion.InductionSmelter.removeRecipe(<minecraft:sand:*>, <nuclearcraft:dust:8>);


//核电工艺 冷却器 in
/*
mods.nuclearcraft.IngotFormer.removeRecipeWithInput();
*/


/*星辉合成
mods.astralsorcery.Altar.removeAltarRecipe("");
*/
mods.astralsorcery.Altar.removeAltarRecipe("astralsorcery:shaped/attunementaltar");
mods.astralsorcery.Altar.removeAltarRecipe("astralsorcery:shaped/internal/altar/ritualpedestal");
mods.astralsorcery.Altar.removeAltarRecipe("astralsorcery:shaped/internal/altar/upgrade_tier4");
mods.astralsorcery.Altar.removeAltarRecipe("astralsorcery:shaped/internal/altar/observatory");

//精灵交易
val ElvenTrade as IItemStack[] = [
    <botania:quartz:5>,
];

for recipeItem in ElvenTrade{
mods.botania.ElvenTrade.removeRecipe(recipeItem);
}

//合金窑 输出
/*
val immersiveengineeringAlloySmelter as IItemStack[] = [
];

for recipeItem in immersiveengineeringAlloySmelter{
mods.immersiveengineering.AlloySmelter.removeRecipe(recipeItem);
}
*/
//电弧炉 输出
val immersiveengineeringArcFurnace as IItemStack[] = [
];

for recipeItem in immersiveengineeringArcFurnace{
mods.immersiveengineering.ArcFurnace.removeRecipe(recipeItem);
}

//合金炉 输出
val nuclearcraftnuclearcraft as IItemStack[] = [
];

for recipeItem in nuclearcraftnuclearcraft{
mods.nuclearcraft.AlloyFurnace.removeRecipeWithOutput(recipeItem);
}


//数控机床
val mekanismstamping as IItemStack[] = [
];

for recipeItem in mekanismstamping{
    mods.mekanism.stamping.removeRecipe(recipeItem);
}

//化学结晶
val chemicalcrystallizer as IItemStack[] = [
<mekanism:otherdust:4>
];

for recipeItem in chemicalcrystallizer{
    mods.mekanism.chemical.crystallizer.removeRecipe(recipeItem);
}

//富集仓
mods.mekanism.enrichment.removeRecipe(<mekanism_extras:raw_naquadah>);

//特斯拉线圈
val TeslaCoil as IItemStack[] = [
<minecraft:gold_block>,
<minecraft:gold_ingot>,
<minecraft:gold_nugget>,
<cogwork_bridge_crafts_additions:gold_rod>,
<cogworkbridge:golden_sheet>,
<thermalfoundation:material:33>,
<cogwork_bridge_crafts_additions:gold_wire>,
];

for recipeItem in TeslaCoil{
    mods.cogwork_bridge_crafts_additions.TeslaCoil.removeByInput(recipeItem);
}

//轧机
val RollingMill as IItemStack[] = [

];

for recipeItem in RollingMill{
    mods.cogwork_bridge_crafts_additions.RollingMill.removeByOutput(recipeItem);
}

//车削工厂
val mekanismturning as IItemStack[] = [
    <immersiveengineering:material:1>
];

for recipeItems in mekanismturning{
    mods.mekanism.turning.removeRecipe(recipeItems);
}