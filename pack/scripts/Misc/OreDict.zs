#priority 120
import crafttweaker.item.IItemStack;

//唱片
val Record as IItemStack[] = [
<suikecherry:music_disc_relic>,
<botania:recordgaia1>,
<botania:recordgaia2>,
<extrabotany:recordgaia3>,
<extrabotany:recordherrscher>,
<farmers_future_delight:music_disc_otherside>,
<farmers_future_delight:music_disc_pigstep>
];

for recipeItem in Record {
<ore:record>.add(Record);
}

//腐化木板
val Taint_Planks as IItemStack[] = [
<thaumadditions:taintwood_planks>,
<forbiddenmagicre:taint_planks>
];

for recipeItem in Taint_Planks {
<ore:taint_planks>.add(Taint_Planks);
}

//沥青
val Asphalt as IItemStack[] = [
<immersivepetroleum:material>,
<thermalfoundation:material:892>
];

for recipeItem in Asphalt {
<ore:asphalt>.add(Asphalt);
}

//钚
val Plutoniumpellet as IItemStack[] = [
<ic2:nuclear:3>,
<mekanism:plutoniumpellet>
];

for recipeItem in Plutoniumpellet {
<ore:PlutoniumPellet>.add(Plutoniumpellet);
}

//Lv1电路板
//<ore:circuitBasic>.add(<immersiveengineering:material:27>);

//盖革计数器
val Geiger_Counter as IItemStack[] = [
<mekanism:geiger_counter>,
<nuclearcraft:geiger_counter>
];

for recipeItem in Geiger_Counter {
<ore:geiger_counter>.add(Geiger_Counter);
}

//染料
val dye as IItemStack[] = [
<forbiddenmagicre:resourcefm:1>
];

for recipeItem in dye {
<ore:dye>.add(dye);
}

//纹饰
val armor_trim_smithing_template as IItemStack[] = [
<suikecherry:coast_armor_trim_smithing_template>,
<suikecherry:sentry_armor_trim_smithing_template>,
<suikecherry:eye_armor_trim_smithing_template>,
<suikecherry:dune_armor_trim_smithing_template>,
<suikecherry:host_armor_trim_smithing_template>,
<suikecherry:shaper_armor_trim_smithing_template>,
<suikecherry:raiser_armor_trim_smithing_template>,
<suikecherry:raiser_armor_trim_smithing_template>,
<suikecherry:flow_armor_trim_smithing_template>,
<suikecherry:vex_armor_trim_smithing_template>,
<suikecherry:ward_armor_trim_smithing_template>,
<suikecherry:snout_armor_trim_smithing_template>,
<suikecherry:spire_armor_trim_smithing_template>,
<suikecherry:tide_armor_trim_smithing_template>,
<suikecherry:silence_armor_trim_smithing_template>,
<suikecherry:rib_armor_trim_smithing_template>,
<suikecherry:wild_armor_trim_smithing_template>,
<suikecherry:bolt_armor_trim_smithing_template>,
<suikecherry:wayfinder_armor_trim_smithing_template>
];

for recipeItem in armor_trim_smithing_template {
<ore:armor_trim_smithing_template>.add(armor_trim_smithing_template);
}

//远古残骸 凝矿兰用
<ore:netherite_scrap>.add(<farmers_future_delight:ancient_debris>);

//小刀
val toolKnife as IItemStack[] =[
<mekanism:meka_tool:*>,
<mekanism:atomicdisassembler:*>,
<nuclearcraft:spaxelhoe_boron:*>,
<nuclearcraft:spaxelhoe_tough:*>,
<nuclearcraft:spaxelhoe_hard_carbon:*>,
<nuclearcraft:spaxelhoe_boron_nitride:*>,
<farmersdelight:flint_knife:*>,
<farmersdelight:iron_knife:*>,
<farmersdelight:golden_knife:*>,
<farmersdelight:diamond_knife:*>,
<farmersdelight:netherite_knife:*>,
];

for recipeItem in toolKnife{
    <ore:toolKnife>.add(toolKnife);
}

//朱砂与水银
<ore:ingotCinnabar>.remove(<thaumcraft:quicksilver>); 
<ore:ingotCinnabar>.add(<thermalfoundation:material:866>);

//镭
<ore:dustIrradium>.add(<nuclearcraft:fission_dust:1>);

//石头
<ore:stone>.remove(<farmers_future_delight:tuff>);