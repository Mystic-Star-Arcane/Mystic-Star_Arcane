import crafttweaker.mods.ILoadedMods;
import crafttweaker.item.IItemStack;
import mods.zenutils.I18n;
//.addTooltip("");

val thermalHammerCompressionTooltipHammers as IItemStack[] = [
    <thermalfoundation:tool.hammer_copper:*>,
    <thermalfoundation:tool.hammer_tin:*>,
    <thermalfoundation:tool.hammer_silver:*>,
    <thermalfoundation:tool.hammer_lead:*>,
    <thermalfoundation:tool.hammer_aluminum:*>,
    <thermalfoundation:tool.hammer_nickel:*>,
    <thermalfoundation:tool.hammer_platinum:*>,
    <thermalfoundation:tool.hammer_steel:*>,
    <thermalfoundation:tool.hammer_electrum:*>,
    <thermalfoundation:tool.hammer_invar:*>,
    <thermalfoundation:tool.hammer_bronze:*>,
    <thermalfoundation:tool.hammer_constantan:*>,
    <thermalfoundation:tool.hammer_iron:*>,
    <thermalfoundation:tool.hammer_diamond:*>,
    <thermalfoundation:tool.hammer_gold:*>
];

for hammer in thermalHammerCompressionTooltipHammers {
    hammer.addTooltip("手持锤子右键打开锤子压缩 GUI");
    hammer.addTooltip("手持锤子时自动压缩");
}

//---------------------------------------------------------------tell---------------------------------------------------------------
    //已弃用
val yqy as IItemStack[] = [
    <eplus:table_upgrade>,
    <appliedenergistics2:part:301>,
    <mekanism:basicblock3:1>,
    <gugu-utils:energyoutputport>,
    <toolbelt:pouch>,
    <simplevoidworld:portal>,
    <appliedenergistics2:material:3>,
    ];

for recipeItem in yqy {
    recipeItem.addTooltip("§4已弃用");
    }

val decorative as IItemStack[] = [
];

for item in decorative {
    item.addTooltip("仅装饰，无实际用途");
}
    <thaumicwonders:creative_essentia_jar>.addTooltip("§a制作需要16的稳定度，制作时务必小心");
    <thaumicwonders:creative_essentia_jar>.addTooltip("§5无限源质！");

    <omniwand:wand>.addTooltip("§4被合成的物品请先取出来再清空配置");
    <omniwand:wand>.addTooltip("§4如果在内部清空配置，可能会导致该物品连同其他物品消失！");

    <liquid:shimmer>.addTooltip("只是一个彩蛋");

    <minecraft:spawn_egg>.withTag({EntityTag: {id: "ancientspellcraft:class_wizard"}}).addTooltip("可合成");
    <minecraft:spawn_egg>.withTag({EntityTag: {id: "ebwizardry:wizard"}}).addTooltip("可合成");

    <packagedauto:packager>.addTooltip("推荐使用§9ME封包供应器");
    <packagedauto:unpackager>.addTooltip("推荐使用§9ME封包供应器");

    <thaumicconcilium:destabilized_crystal>.addTooltip("使用对应的§9魔力水晶碎片§7右键为其传输源质");
    <thaumicconcilium:vis_condenser>.addTooltip("在上方放置§9不稳定晶簇§7使用红石脉冲激活§9魔力电容器");

    <botania:enchantedsoil>.addTooltip("可被精准采集收集");

    <infinite_upgrade_card:infinite_upgrade>.addTooltip("无限安装：");
    <infinite_upgrade_card:infinite_upgrade>.addTooltip("速度升级*8");
    <infinite_upgrade_card:infinite_upgrade>.addTooltip("能量升级*8");
    <infinite_upgrade_card:infinite_upgrade>.addTooltip("降噪升级最大数量");
    <infinite_upgrade_card:infinite_upgrade>.addTooltip("对大型多方块机器无效");

    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("无限安装：");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("速度升级*17");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("能量升级*32");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("过滤升级最大数量");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("降噪升级最大数量");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("气体升级最大数量");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("堆叠升级最大数量");
    <infinite_upgrade_card:super_infinite_upgrade>.addTooltip("对大型多方块机器无效");



    <modularmachinery:astralsorceryblockaltar1_controller>.addTooltip("§f组装完成后自动转化为§a星辉祭坛");
    <modularmachinery:astralsorceryblockaltar2_controller>.addTooltip("§f组装完成后自动转化为§a天辉祭坛");
    <modularmachinery:astralsorceryblockaltar3_controller>.addTooltip("§f组装完成后自动转化为§a五彩祭坛");
    <modularmachinery:astralsorceryblockattunementaltar_controller>.addTooltip("§f组装完成后自动转化为§a共鸣祭坛");
    <modularmachinery:astralsorceryblockstarlightinfuser_controller>.addTooltip("§f组装完成后自动转化为§a星能注入器");
    <modularmachinery:astralsorceryblockritualpedestal_controller>.addTooltip("§f组装完成后自动转化为§a仪式基座");
    <modularmachinery:astralsorceryblockritualpedestal_controllerpro_controller>.addTooltip("§f组装完成后自动转化为§a仪式基座");
    <modularmachinery:refineryhelp_controller>.addTooltip("§f组装完成后自动转化为§a重型工程块");
    <modularmachinery:excavatorhelp_controller>.addTooltip("§f组装完成后自动转化为§a重型工程块");
    <modularmachinery:crudeblastfurnacehelp_controller>.addTooltip("§f组装完成后自动转化为§a高炉砖");
    <modularmachinery:distillationtowerhelp_controller>.addTooltip("§f组装完成后自动转化为§a输液管");
    <modularmachinery:improvedblastfurnacehelp_controller>.addTooltip("§f组装完成后自动转化为§a强化高炉砖");
    <modularmachinery:arcfurnacehelp_controller>.addTooltip("§f组装完成后自动转化为§a红石工程块");
    <modularmachinery:arcfurnacehelp_controller>.addTooltip("§f因“炼药锅”方块数据特殊，需要手动放置");
    <modularmachinery:dieselgeneratorhelp_controller>.addTooltip("§f组装完成后自动转化为§a散热器模块");
    <modularmachinery:industrialsqueezerhelp_controller>.addTooltip("§f组装完成后自动转化为§a输液管");
    <modularmachinery:industrialfermenterhelp_controller>.addTooltip("§f组装完成后自动转化为§a输液管");
    <modularmachinery:industrialfermenterhelp_controller>.addTooltip("§f因“炼药锅”方块数据特殊，需要手动放置");
    <modularmachinery:pumpjackhelp_controller>.addTooltip("§f组装完成后自动转化为§a输液管");
    <modularmachinery:mixerhelp_controller>.addTooltip("§f组装完成后自动转化为§a输液管");
    <modularmachinery:alloykilnhelp_controller>.addTooltip("§f组装完成后自动转化为§a窑砖");
    <modularmachinery:crusherhelp_controller>.addTooltip("§f组装完成后自动转化为§a轻型工程块");
    <modularmachinery:cokeovenhelp_controller>.addTooltip("§f组装完成后自动转化为§a焦炉砖");

    <modularmachineryaddons:advancedmachineassembler>.addTooltip("§e允许使用 ME网络的物品 组装模块化机械");

    <modularmachineryaddons:advancedmachinedisassembler>.addTooltip("§e右击 模块化控制器 以快速破坏");

    <modularmachineryaddons:radiationsponge>.addTooltip("§7只对核电辐射有效");

    <mekceumoremachine:connector>.addTooltip("§6潜行+右键 无线供能站底部方块 以获取位置。");
<mekceumoremachine:connector>.addTooltip("§6潜行+右键 非无线供能站底部方块 以清空位置。");

val mmcehead as IItemStack[] = [
    <modularmachinery:blockcontroller>,
    <modularmachinery:blockfactorycontroller>,
];
for recipeItem in mmcehead{
    recipeItem.addTooltip("如果你在查看 JEI，请查看下方对应机器的控制器。");
}

    <botania:spreader>.addTooltip("§c除非你需要使用透镜，否则请不要使用魔力发射器！");
    <botania:spreader>.addTooltip("§e产能花可直接绑定魔力池 §f|| §2符文祭坛、植物酿造台支持使用火花。");


val botaniaspecialflower2botaniccheaterbotanic_cheater as IItemStack[] = [
    <botania:specialflower>.withTag({type: "endoflame"}),
    <botania:specialflower>.withTag({type: "thermalily"}),
    <botania:specialflower>.withTag({type: "gourmaryllis"})
];

for recipeItem in botaniaspecialflower2botaniccheaterbotanic_cheater{
    recipeItem.addTooltip("§2支持使用 §e“植物魔法自动补给器”§2简易实现自动化。");
}

    <botaniccheater:botanic_cheater>.addTooltip("§2支持的花朵请前往§e“植物魔法辞典”§2查看。");

val contenttweakerkittip as IItemStack[] = [
    <contenttweaker:nilfheimupgradeincremental>,
    <contenttweaker:muspelheimupgradeincremental>,
    <contenttweaker:alfheimupgradeincremental>,
    <contenttweaker:asgardupgradeincremental>,
    <contenttweaker:godupgradeincremental>
];

for recipeItem in contenttweakerkittip{
    recipeItem.addTooltip("§c升级时候不保留原方块的 NBT 。");
}

val wand as IItemStack[] =[
    <appliedenergistics2:certus_quartz_wrench>,
    <appliedenergistics2:nether_quartz_wrench>,
    <appliedenergistics2:network_tool>,
    <astralsorcery:itemwand>,
    <botania:twigwand>,
    <environmentaltech:tool_multiblock_assembler>,
    <immersiveengineering:tool:0>,
    <mekanism:configurator>,
    <rftools:smartwrench>,
    <thermalfoundation:wrench>,
    <nuclearcraft:multitool>,
    <packagedauto:settings_cloner>,
    <thaumcraft:caster_basic>,
    <thaumicaugmentation:gauntlet>,
    <thaumicaugmentation:gauntlet:1>,
    <ae2stuff:wireless_kit>,
    <ae2stuff:visualiser>,
    <astralsorcery:itemlinkingtool>,
    <betterbuilderswands:wandunbreakable:12>,
    <betterbuilderswands:wandunbreakable:13>,
    <betterbuilderswands:wandunbreakable:14>,
    <extrabotany:binder>,
    <extrabotany:manareader>,
    <nuclearcraft:geiger_counter>,
    <mekanism:geiger_counter>,
    <botania:sextant>,
    <astralsorcery:itemsextant>,
    <modularmachineryaddons:advancedmachineassembler>,
    <modularmachineryaddons:advancedmachinedisassembler>,
    <minecraft:stick>,
    <mekceumoremachine:connector>,
    <mekeng:portable_gas_cell>,
    <botania:obediencestick>,
    <ae2stuff:adv_wireless_kit>,
    <contenttweaker:void_teleporter>,
    <mekanism_advanced_configuration_card:advanced_configuration_card>,
    <cogworkbridge:wrench>,
    <toilet_logistics:toilet_plunger>,
    <resourcefulbees:beepedia>,
    <resourcefulbees:beepedia_creative>,

];

for recipeItem in wand{
    recipeItem.addTooltip("§f可与“§6全能魔杖”§f合成");
}

    <immersiveengineering:wooden_device0:2>.addTooltip("不可用，请使用工作台代替");
    <contenttweaker:nyonio>.addTooltip("§d奇怪的事情什么的不要啊");
    <threng:machine:4>.addTooltip("§f建议使用 §2“ME通用缓存指令器”");
    <enderstorage:ender_storage:1>.addTooltip("§a支持传输：流体、化学品、魔力（Mana）");

    <botania:specialflower>.withTag({type: "solegnoliaChibi"}).addTooltip("§8不想让自动化机器力的掉落物被吸走？试试§b“消磁器”§8吧！");
    <botania:specialflower>.withTag({type: "solegnolia"}).addTooltip("§8不想让自动化机器力的掉落物被吸走？试试§b“消磁器”§8吧！");
    <botania:floatingspecialflower>.withTag({type: "solegnoliaChibi"}).addTooltip("§8不想让自动化机器力的掉落物被吸走？试试§b“消磁器”§8吧！");
    <botania:floatingspecialflower>.withTag({type: "solegnolia"}).addTooltip("§8不想让自动化机器力的掉落物被吸走？试试§b“消磁器”§8吧！");

    <forbiddenmagicre:purifying_shovel>.addTooltip("§a右键后清理以玩家为中心21边长的立方体内全部腐化方块");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§a并清除相同范围内所有的腐化孢子、腐化孢子巢穴、腐化魔蛛");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化喷泉->灰烬块");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化肿泡->灰烬块");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化原木->灰烬块");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化岩石->透水石");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化泥土->泥土");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3腐化草丛->枯死的灌木");
    <forbiddenmagicre:purifying_shovel>.addTooltip("§3陈年污点->缠根泥土");
    <mekanismgenerators:generator2:4>.addTooltip("§7输出红石信号需要“§f红石比较器§7”");

    <ae2fc:fluid_drop>.addTooltip("§2这是液滴，放回ME网络中转换回流体");

    <contenttweaker:radiation_cleaner>.addTooltip("§3右键后清理Mek的环境和自身辐射");

val ae2Parts as IItemStack[] = [
    <appliedenergistics2:part:0>,
    <appliedenergistics2:part:1>,
    <appliedenergistics2:part:2>,
    <appliedenergistics2:part:3>,
    <appliedenergistics2:part:4>,
    <appliedenergistics2:part:5>,
    <appliedenergistics2:part:6>,
    <appliedenergistics2:part:7>,
    <appliedenergistics2:part:8>,
    <appliedenergistics2:part:9>,
    <appliedenergistics2:part:10>,
    <appliedenergistics2:part:11>,
    <appliedenergistics2:part:12>,
    <appliedenergistics2:part:13>,
    <appliedenergistics2:part:14>,
    <appliedenergistics2:part:15>,
    <appliedenergistics2:part:16>,
    <appliedenergistics2:part:20>,
    <appliedenergistics2:part:21>,
    <appliedenergistics2:part:22>,
    <appliedenergistics2:part:23>,
    <appliedenergistics2:part:24>,
    <appliedenergistics2:part:25>,
    <appliedenergistics2:part:26>,
    <appliedenergistics2:part:27>,
    <appliedenergistics2:part:28>,
    <appliedenergistics2:part:29>,
    <appliedenergistics2:part:30>,
    <appliedenergistics2:part:31>,
    <appliedenergistics2:part:32>,
    <appliedenergistics2:part:33>,
    <appliedenergistics2:part:34>,
    <appliedenergistics2:part:35>,
    <appliedenergistics2:part:36>,
    <appliedenergistics2:part:40>,
    <appliedenergistics2:part:41>,
    <appliedenergistics2:part:42>,
    <appliedenergistics2:part:43>,
    <appliedenergistics2:part:44>,
    <appliedenergistics2:part:45>,
    <appliedenergistics2:part:46>,
    <appliedenergistics2:part:47>,
    <appliedenergistics2:part:48>,
    <appliedenergistics2:part:49>,
    <appliedenergistics2:part:50>,
    <appliedenergistics2:part:51>,
    <appliedenergistics2:part:52>,
    <appliedenergistics2:part:53>,
    <appliedenergistics2:part:54>,
    <appliedenergistics2:part:55>,
    <appliedenergistics2:part:56>
];

for item in ae2Parts {
    item.addTooltip("§2最多传输32频道");
}

val ae2Parts128 as IItemStack[] = [
    <appliedenergistics2:part:60>,
    <appliedenergistics2:part:61>,
    <appliedenergistics2:part:62>,
    <appliedenergistics2:part:63>,
    <appliedenergistics2:part:64>,
    <appliedenergistics2:part:65>,
    <appliedenergistics2:part:66>,
    <appliedenergistics2:part:67>,
    <appliedenergistics2:part:68>,
    <appliedenergistics2:part:69>,
    <appliedenergistics2:part:70>,
    <appliedenergistics2:part:71>,
    <appliedenergistics2:part:72>,
    <appliedenergistics2:part:73>,
    <appliedenergistics2:part:74>,
    <appliedenergistics2:part:75>,
    <appliedenergistics2:part:76>,
    <appliedenergistics2:part:500>,
    <appliedenergistics2:part:501>,
    <appliedenergistics2:part:502>,
    <appliedenergistics2:part:503>,
    <appliedenergistics2:part:504>,
    <appliedenergistics2:part:505>,
    <appliedenergistics2:part:506>,
    <appliedenergistics2:part:507>,
    <appliedenergistics2:part:508>,
    <appliedenergistics2:part:509>,
    <appliedenergistics2:part:510>,
    <appliedenergistics2:part:511>,
    <appliedenergistics2:part:512>,
    <appliedenergistics2:part:513>,
    <appliedenergistics2:part:514>,
    <appliedenergistics2:part:515>,
    <appliedenergistics2:part:516>
];

for item in ae2Parts128 {
    item.addTooltip("§2最多传输128频道");
}

<appliedenergistics2:controller>.addTooltip("§2每个面最多提供128频道");

<contenttweaker:precision_cutting_machine:*>.addTooltip("使用锯片修复时，回复500点耐久");
<contenttweaker:precision_cutting_machine:*>.addTooltip("使用强化铱铁合金板修复时，回复4000点耐久");

<contenttweaker:engineers_screwdriver:*>.addTooltip("使用铁棒修复时，回复400点耐久");

<contenttweaker:electric_soldering_iron:*>.addTooltip("使用红石粉修复时，回复150点耐久");
<contenttweaker:electric_soldering_iron:*>.addTooltip("使用红石块修复时，回复1350点耐久");

<contenttweaker:fiberglass>.addTooltip("§4§l小心刺伤！");

<tfstorage:tfunit>.addTooltip("§2升级时继承原有数据。");
<tfstorage:tfunit:1>.addTooltip("§2升级时继承原有数据。");
<tfstorage:tfunit:2>.addTooltip("§2升级时继承原有数据。");
<tfstorage:tfunit:3>.addTooltip("§2升级时继承原有数据。");

<tfstorage:tfbag>.addTooltip("§2升级时继承原有数据。");
<tfstorage:tfbag:1>.addTooltip("§2升级时继承原有数据。");

<contenttweaker:void_teleporter>.addTooltip("§7在§3非虚空维度§7使用时，传送到§3虚空维度§7相同位置");
<contenttweaker:void_teleporter>.addTooltip("§7在§3虚空维度§7使用时，传送到§3主世界§7相同位置");
<contenttweaker:void_teleporter>.addTooltip("§7传送时不会生成落脚方块，§4注意安全");

<contenttweaker:rescue_platform>.addTooltip("使用后，在下方10格生成21*21的玻璃平台");
<contenttweaker:dome_platform>.addTooltip("使用后，在255层生成101*101的玻璃穹顶");

<ae2stuff:wireless>.addTooltip("§2最多传输32频道");
<ae2stuff:wireless_hub>.addTooltip("§2最多传输128频道");
<ae2stuff:wireless_hub>.addTooltip("§2最多连接32个无线接入器");

<contenttweaker:compressedetherstarnetherstar>.addTooltip("§7提供 80 单位下界之星灌注");
<contenttweaker:compressedethernetherite>.addTooltip("§7提供 80 单位下界合金灌注");
<contenttweaker:compressedetherneutron>.addTooltip("§7提供 80 单位中子灌注");
<mekanism:compressedcarbon>.addTooltip("§7提供 80 单位碳灌注");
<mekanism:compressedredstone>.addTooltip("§7提供 80 单位红石灌注");
<mekanism:compresseddiamond>.addTooltip("§7提供 80 单位钻石灌注");
<mekanism:compressedobsidian>.addTooltip("§7提供 80 单位黑曜石灌注");

<contenttweaker:basic_compressedetherstarnetherstar>.addTooltip("§a提供 240 单位下界之星灌注");
<contenttweaker:advanced_compressedetherstarnetherstar>.addTooltip("§4提供 400 单位下界之星灌注");
<contenttweaker:elite_compressedetherstarnetherstar>.addTooltip("§1提供 560 单位下界之星灌注");
<contenttweaker:ultimate_compressedetherstarnetherstar>.addTooltip("§5提供 720 单位下界之星灌注");

<contenttweaker:basic_compressedethernetherite>.addTooltip("§a提供 240 单位下界合金灌注");
<contenttweaker:advanced_compressedethernetherite>.addTooltip("§4提供 400 单位下界合金灌注");
<contenttweaker:elite_compressedethernetherite>.addTooltip("§1提供 560 单位下界合金灌注");
<contenttweaker:ultimate_compressedethernetherite>.addTooltip("§5提供 720 单位下界合金灌注");

<contenttweaker:basic_compressedetherneutron>.addTooltip("§a提供 240 单位中子灌注");
<contenttweaker:advanced_compressedetherneutron>.addTooltip("§4提供 400 单位中子灌注");
<contenttweaker:elite_compressedetherneutron>.addTooltip("§1提供 560 单位中子灌注");
<contenttweaker:ultimate_compressedetherneutron>.addTooltip("§5提供 720 单位中子灌注");

<contenttweaker:basic_compressedcarbon>.addTooltip("§a提供 240 单位碳灌注");
<contenttweaker:advanced_compressedcarbon>.addTooltip("§4提供 400 单位碳灌注");
<contenttweaker:elite_compressedcarbon>.addTooltip("§1提供 560 单位碳灌注");
<contenttweaker:ultimate_compressedcarbon>.addTooltip("§5提供 720 单位碳灌注");

<contenttweaker:basic_compressedredstone>.addTooltip("§a提供 240 单位红石灌注");
<contenttweaker:advanced_compressedredstone>.addTooltip("§4提供 400 单位红石灌注");
<contenttweaker:elite_compressedredstone>.addTooltip("§1提供 560 单位红石灌注");
<contenttweaker:ultimate_compressedredstone>.addTooltip("§5提供 720 单位红石灌注");

<contenttweaker:basic_compresseddiamond>.addTooltip("§a提供 240 单位钻石灌注");
<contenttweaker:advanced_compresseddiamond>.addTooltip("§4提供 400 单位钻石灌注");
<contenttweaker:elite_compresseddiamond>.addTooltip("§1提供 560 单位钻石灌注");
<contenttweaker:ultimate_compresseddiamond>.addTooltip("§5提供 720 单位钻石灌注");

<contenttweaker:basic_compressedobsidian>.addTooltip("§a提供 240 单位黑曜石灌注");
<contenttweaker:advanced_compressedobsidian>.addTooltip("§4提供 400 单位黑曜石灌注");
<contenttweaker:elite_compressedobsidian>.addTooltip("§1提供 560 单位黑曜石灌注");
<contenttweaker:ultimate_compressedobsidian>.addTooltip("§5提供 720 单位黑曜石灌注");

<arcane_core:atuo_scribing_tools:*>.addTooltip("消耗耐久自动获得研究点");

<opencomputers:cable>.addTooltip("可以连接算力设备");
//---------------------------------------------------------------ban---------------------------------------------------------------
    //已禁用
val yjy as IItemStack[] = [
    <ic2:te:1>,
    <ic2:te:65>,
    <ic2:te:82>,
    <ic2:mining_laser>,
    <ic2:te:88>,
    <ic2:te:89>,
    <immersiveengineering:toolbox>,
    <tconstruct:throwball:1>,
    <appliedenergistics2:part:302>,
    <appliedenergistics2:part:321>,
    <appliedenergistics2:spatial_pylon>,
    <appliedenergistics2:spatial_storage_cell_128_cubed>,
    <appliedenergistics2:spatial_storage_cell_16_cubed>,
    <appliedenergistics2:spatial_storage_cell_2_cubed>,
    <appliedenergistics2:material:34>,
    <appliedenergistics2:material:33>,
    <appliedenergistics2:material:32>,
    <botania:laputashard:*>,
    <botania:manabomb>,
    <botania:redstringcontainer>,
    <mekanismgenerators:generator:13>,
    <mekanism:basicblock:6>.withTag({tier: 0}),
    <mekanism:basicblock:6>.withTag({tier: 1}),
    <mekanism:basicblock:6>.withTag({tier: 2}),
    <mekanism:basicblock:6>.withTag({tier: 3}),
    <mekanism:anchorupgrade>,
    <randomthings:enderanchor>,
    <botania:lens:13>,
    <botania:lens:7>,
    <mekanism:transmitter:3>,
    <mekanism:machineblock:15>,
    <botania:blackholetalisman>,
    <botania:enderhand>,
    <thaumcraft:seal:2>,
    <thaumcraft:seal:3>,
    <thaumcraft:seal:6>,
    <thaumcraft:seal:7>,
    <thaumicwonders:disjunction_cloth>,
    <mekanism:robit>,
    <nae2:part>,
    <mekanism:machineblock:13>,
    <opencomputers:upgrade:4>,
    <mekanismmultiblockmachine:largewindgenerator>,
    <mekanism:basicblock2:1>,
    <mekanism:basicblock2:2>,
    <mekanism:basicblock2:3>,
    <mekanism:basicblock2:4>,
    <mekceumoremachine:largemachineryupgradecomponents>,
    <thaumadditions:entity_summoner>,
    <forbiddenmagicre:wrath_cage>,
    <thaumadditions:adaminite_smelter>,
    <thaumadditions:mithminite_smelter>,
    <appliedenergistics2:spatial_io_port>,
    <ic2:te:2>,
    <thermalexpansion:cache>,
    <botania:specialflower>.withTag({type: "entropinnyum"}),
    <botania:floatingspecialflower>.withTag({type: "entropinnyum"}),
    <extrabotany:allforone>,
    <immersiveengineering:wooden_device0:2>,
    <mekanismgenerators:generator:8>,
    <mekanismgenerators:generator:10>,
    <mekanismgenerators:generator:11>,
    <mekanismgenerators:generator:12>,
    <mekanismgenerators:generator:7>,
    <mekanismgenerators:generator:9>,
    <mekanism:transmitter:4>,
    <mekceumoremachine:voidmineralgenerator>,
    <mekanism:machineblock4:14>,
    <rftools:spawner>,
    <botania:specialflower>.withTag({type: "loonium"}),
    <botania:floatingspecialflower>.withTag({type: "loonium"}),
    <extrabotany:masterhandbag>,
    <thermalfoundation:tome_lexicon>,
    <mekanism:machineblock3:3>,
    <thermalexpansion:device:7>,
    <ic2:te:66>,
    <ic2:te:67>,
    <mekanism_extras:absolute_bin>,
    <mekanism_extras:supreme_bin>,
    <mekanism_extras:cosmic_bin>,
    <mekanism_extras:infinite_bin>,
    <mekanism_extras:absolute_logistical_transporter>,
    <mekanism_extras:supreme_logistical_transporter>,
    <mekanism_extras:cosmic_logistical_transporter>,
    <mekanism_extras:infinite_logistical_transporter>,
];

for recipeItem in yjy {
    recipeItem.addTooltip("§4已禁用，你不能拥有该物品");
    }

    <immersiveengineering:toolbox>.addTooltip("§4已禁止右键");

    <twilightforest:uncrafting_table>.addTooltip("§4已禁用拆解功能");


val tcm as IItemStack[] = [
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

for recipeItem in tcm {
    recipeItem.addTooltip("§9因为太超模，所以被禁用了");
    }


//---------------------------------------------------------------del---------------------------------------------------------------

val willdel as IItemStack[] = [
];

for recipeItem in willdel {
    recipeItem.addTooltip("§4计划移除");
}
//---------------------------------------------------------------shift---------------------------------------------------------------
    //按住shift查看更多
    <threng:big_assembler:*>.addShiftTooltip("§d请不要使用“§f建筑手杖§d”放置该方块，放置后会出现不可破坏的问题。若不慎放置，请第一时间按“§eCrtl + Z§d”进行撤回！","§5按住 §6Shift §5查看提示");
    <threng:machine:*>.addShiftTooltip("§d请不要使用“§f建筑手杖§d”放置该方块，放置后会出现不可破坏的问题。若不慎放置，请第一时间按“§eCrtl + Z§d”进行撤回！","§5按住 §6Shift §5查看提示");

    //可使用 “六分仪” 快速搭建
val lfyksdj as IItemStack[] = [
    <modularmachinery:astralsorceryblockaltar3_controller>,
    <modularmachinery:astralsorceryblockaltar4_controller>,
    <modularmachinery:astralsorceryblockaltar1_controller>,
    <modularmachinery:astralsorceryblockaltar2_controller>,
    <modularmachinery:astralsorceryblockattunementaltar_controller>,
    <modularmachinery:astralsorceryblockritualpedestal_controller>,
    <modularmachinery:astralsorceryblockstarlightinfuser_controller>,
    <ecoaeextension:extendable_digital_storage_subsystem_l4>,
    <ecoaeextension:extendable_digital_storage_subsystem_l6>,
    <ecoaeextension:extendable_digital_storage_subsystem_l9>,
    <ecoaeextension:extendable_fabricator_subsystem_l4>,
    <ecoaeextension:extendable_fabricator_subsystem_l6>,
    <ecoaeextension:extendable_fabricator_subsystem_l9>,
    <ecoaeextension:extendable_calculator_subsystem_l4>,
    <ecoaeextension:extendable_calculator_subsystem_l6>,
    <ecoaeextension:extendable_calculator_subsystem_l9>,
    <modularmachinery:astralsorceryblockritualpedestal_controllerpro_controller>,
    <modularmachinery:refineryhelp_controller>,
    <modularmachinery:excavatorhelp_controller>,
    <modularmachinery:crudeblastfurnacehelp_controller>,
    <modularmachinery:distillationtowerhelp_controller>,
    <modularmachinery:improvedblastfurnacehelp_controller>,
    <modularmachinery:arcfurnacehelp_controller>,
    <modularmachinery:dieselgeneratorhelp_controller>,
    <modularmachinery:industrialsqueezerhelp_controller>,
    <modularmachinery:industrialfermenterhelp_controller>,
    <modularmachinery:pumpjackhelp_controller>,
    <modularmachinery:mixerhelp_controller>,
    <modularmachinery:alloykilnhelp_controller>,
    <modularmachinery:crusherhelp_controller>,
    <modularmachinery:cokeovenhelp_controller>,
    ];

for recipeItem in lfyksdj {
    recipeItem.addShiftTooltip("§f可使用 “§6高级机械组装器§f” 或 “§6木棍§f” 快速搭建","§5按住 §6Shift §5查看提示");
}
