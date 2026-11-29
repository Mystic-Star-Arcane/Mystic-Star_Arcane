#loader contenttweaker
import mods.contenttweaker.CreativeTab;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;
import mods.contenttweaker.Block;
import mods.contenttweaker.ItemFood;

//---------------------------------------------------方块---------------------------------------------------

//裂变反应堆外壳
var frc = VanillaFactory.createBlock("fission_reactor_casing", <blockmaterial:iron>);

frc.fullBlock = false;
frc.lightOpacity = 0;
frc.translucent = false;
frc.lightValue = 0.0;
frc.blockHardness = 5.0;
frc.blockResistance = 5.0;
frc.toolClass = "pickaxe";
frc.toolLevel = 2;
frc.blockSoundType = <soundtype:stone>;
frc.creativeTab = <creativetab:misc>;
frc.register();

//甘蔗块
var rb = VanillaFactory.createBlock("reedBlock", <blockmaterial:iron>);

rb.fullBlock = false;
rb.lightOpacity = 0;
rb.translucent = false;
rb.lightValue = 0.0;
rb.blockHardness = 5.0;
rb.blockResistance = 5.0;
rb.toolClass = "axe";
rb.toolLevel = 1;
rb.blockSoundType = <soundtype:stone>;
rb.creativeTab = <creativetab:misc>;
rb.register();

//裂变燃料组件
var ffa = VanillaFactory.createBlock("fission_fuel_assembly", <blockmaterial:iron>);

ffa.fullBlock = false;
ffa.lightOpacity = 0;
ffa.translucent = false;
ffa.lightValue = 0.0;
ffa.blockHardness = 5.0;
ffa.blockResistance = 5.0;
ffa.toolClass = "pickaxe";
ffa.toolLevel = 2;
ffa.blockSoundType = <soundtype:stone>;
ffa.creativeTab = <creativetab:misc>;
ffa.register();

//控制棒组件
var cra = VanillaFactory.createBlock("control_rod_assembly", <blockmaterial:iron>);

cra.fullBlock = false;
cra.lightOpacity = 0;
cra.translucent = false;
cra.lightValue = 0.0;
cra.blockHardness = 5.0;
cra.blockResistance = 5.0;
cra.toolClass = "pickaxe";
cra.toolLevel = 2;
cra.blockSoundType = <soundtype:stone>;
cra.creativeTab = <creativetab:misc>;
cra.register();

//空控制棒组件
var ncra = VanillaFactory.createBlock("null_control_rod_assembly", <blockmaterial:iron>);

ncra.fullBlock = false;
ncra.lightOpacity = 0;
ncra.translucent = false;
ncra.lightValue = 0.0;
ncra.blockHardness = 5.0;
ncra.blockResistance = 5.0;
ncra.toolClass = "pickaxe";
ncra.toolLevel = 2;
ncra.blockSoundType = <soundtype:stone>;
ncra.creativeTab = <creativetab:misc>;
ncra.register();

//印记催化剂
var Imprint_Catalyst = VanillaFactory.createBlock("Imprint_Catalyst", <blockmaterial:iron>);

Imprint_Catalyst.fullBlock = false;
Imprint_Catalyst.lightOpacity = 0;
Imprint_Catalyst.translucent = false;
Imprint_Catalyst.lightValue = 0.0;
Imprint_Catalyst.blockHardness = 5.0;
Imprint_Catalyst.blockResistance = 5.0;
Imprint_Catalyst.toolClass = "pickaxe";
Imprint_Catalyst.toolLevel = 1;
Imprint_Catalyst.blockSoundType = <soundtype:stone>;
Imprint_Catalyst.creativeTab = <creativetab:misc>;
Imprint_Catalyst.register();

//模块化聚变堆框架
var module_reactor_frame = VanillaFactory.createBlock("module_reactor_frame", <blockmaterial:iron>);

module_reactor_frame.fullBlock = false;
module_reactor_frame.lightOpacity = 0;
module_reactor_frame.translucent = false;
module_reactor_frame.lightValue = 0.0;
module_reactor_frame.blockHardness = 5.0;
module_reactor_frame.blockResistance = 5.0;
module_reactor_frame.toolClass = "pickaxe";
module_reactor_frame.toolLevel = 3;
module_reactor_frame.blockSoundType = <soundtype:stone>;
module_reactor_frame.creativeTab = <creativetab:misc>;
module_reactor_frame.register();

//基础工程块
var base_engineering_block = VanillaFactory.createBlock("base_engineering_block", <blockmaterial:iron>);

base_engineering_block.fullBlock = false;
base_engineering_block.lightOpacity = 0;
base_engineering_block.translucent = false;
base_engineering_block.lightValue = 0.0;
base_engineering_block.blockHardness = 5.0;
base_engineering_block.blockResistance = 5.0;
base_engineering_block.toolClass = "pickaxe";
base_engineering_block.toolLevel = 2;
base_engineering_block.blockSoundType = <soundtype:stone>;
base_engineering_block.creativeTab = <creativetab:misc>;
base_engineering_block.register();

//通量石英块
var flux_quartz_block = VanillaFactory.createBlock("flux_quartz_block", <blockmaterial:iron>);

flux_quartz_block.fullBlock = false;
flux_quartz_block.lightOpacity = 0;
flux_quartz_block.translucent = false;
flux_quartz_block.lightValue = 0.0;
flux_quartz_block.blockHardness = 530;
flux_quartz_block.blockResistance = 5.0;
flux_quartz_block.toolClass = "pickaxe";
flux_quartz_block.toolLevel = 0;
flux_quartz_block.blockSoundType = <soundtype:stone>;
flux_quartz_block.creativeTab = <creativetab:ae2_meteorite_addon>;
flux_quartz_block.register();

//魔力石英块
var mana_quartz_block = VanillaFactory.createBlock("mana_quartz_block", <blockmaterial:iron>);

mana_quartz_block.fullBlock = false;
mana_quartz_block.lightOpacity = 0;
mana_quartz_block.translucent = false;
mana_quartz_block.lightValue = 0.0;
mana_quartz_block.blockHardness = 530;
mana_quartz_block.blockResistance = 5.0;
mana_quartz_block.toolClass = "pickaxe";
mana_quartz_block.toolLevel = 0;
mana_quartz_block.blockSoundType = <soundtype:stone>;
mana_quartz_block.creativeTab = <creativetab:ae2_meteorite_addon>;
mana_quartz_block.register();

//化学品石英块
var chemical_quartz_block = VanillaFactory.createBlock("chemical_quartz_block", <blockmaterial:iron>);

chemical_quartz_block.fullBlock = false;
chemical_quartz_block.lightOpacity = 0;
chemical_quartz_block.translucent = false;
chemical_quartz_block.lightValue = 0.0;
chemical_quartz_block.blockHardness = 530;
chemical_quartz_block.blockResistance = 5.0;
chemical_quartz_block.toolClass = "pickaxe";
chemical_quartz_block.toolLevel = 0;
chemical_quartz_block.blockSoundType = <soundtype:stone>;
chemical_quartz_block.creativeTab = <creativetab:ae2_meteorite_addon>;
chemical_quartz_block.register();

//流体石英块
var liquid_quartz_block = VanillaFactory.createBlock("liquid_quartz_block", <blockmaterial:iron>);

liquid_quartz_block.fullBlock = false;
liquid_quartz_block.lightOpacity = 0;
liquid_quartz_block.translucent = false;
liquid_quartz_block.lightValue = 0.0;
liquid_quartz_block.blockHardness = 530;
liquid_quartz_block.blockResistance = 5.0;
liquid_quartz_block.toolClass = "pickaxe";
liquid_quartz_block.toolLevel = 0;
liquid_quartz_block.blockSoundType = <soundtype:stone>;
liquid_quartz_block.creativeTab = <creativetab:ae2_meteorite_addon>;
liquid_quartz_block.register();

//冶金猪脸
var oreboarface = VanillaFactory.createBlock("oreboarface", <blockmaterial:iron>);

oreboarface.fullBlock = false;
oreboarface.lightOpacity = 0;
oreboarface.translucent = false;
oreboarface.lightValue = 0.0;
oreboarface.blockHardness = 530;
oreboarface.blockResistance = 5.0;
oreboarface.toolClass = "axe";
oreboarface.toolLevel = 0;
oreboarface.blockSoundType = <soundtype:stone>;
oreboarface.creativeTab = <creativetab:misc>;
oreboarface.register();

//---------------------------------------------------武器---------------------------------------------------

//彩虹猫剑
val meowmur = VanillaFactory.createExpandItem("Meowmur");
meowmur.maxStackSize = 1;
meowmur.creativeTab = <creativetab:misc>;
meowmur.maxDamage = 300;
meowmur.toolClass = "sword";
meowmur.attackSpeed = -1.0f;
meowmur.attackDamage = 19.0f;
meowmur.register();

//狂星之怒
val star_wrath = VanillaFactory.createExpandItem("Star_Wrath");
star_wrath.maxStackSize = 1;
star_wrath.creativeTab = <creativetab:misc>;
star_wrath.maxDamage = 170;
star_wrath.toolClass = "sword";
star_wrath.attackSpeed = -1.0f;
star_wrath.attackDamage = 16.0f;
star_wrath.register();

//波涌之刃
val influx_waver = VanillaFactory.createExpandItem("Influx_Waver");
influx_waver.maxStackSize = 1;
influx_waver.creativeTab = <creativetab:misc>;
influx_waver.maxDamage = 100;
influx_waver.toolClass = "sword";
influx_waver.attackSpeed = -1.0f;
influx_waver.attackDamage = 9.0f;
influx_waver.register();

//无头骑士剑
val the_horsemans_blade = VanillaFactory.createExpandItem("The_Horsemans_Blade");
the_horsemans_blade.maxStackSize = 1;
the_horsemans_blade.creativeTab = <creativetab:misc>;
the_horsemans_blade.maxDamage = 140;
the_horsemans_blade.toolClass = "sword";
the_horsemans_blade.attackSpeed = -1.0f;
the_horsemans_blade.attackDamage = 14.0f;
the_horsemans_blade.register();

//种子弯刀
val seedler = VanillaFactory.createExpandItem("Seedler");
seedler.maxStackSize = 1;
seedler.creativeTab = <creativetab:misc>;
seedler.maxDamage = 50;
seedler.toolClass = "sword";
seedler.attackSpeed = -1.0f;
seedler.attackDamage = 4.0f;
seedler.register();

//养蜂人
val bee_keeper = VanillaFactory.createExpandItem("Bee_Keeper");
bee_keeper.maxStackSize = 1;
bee_keeper.creativeTab = <creativetab:misc>;
bee_keeper.maxDamage = 30;
bee_keeper.toolClass = "sword";
bee_keeper.attackSpeed = -1.0f;
bee_keeper.attackDamage = 2.0f;
bee_keeper.register();

//---------------------------------------------------食物---------------------------------------------------

//WinRAR
var Compressed_biscuits = VanillaFactory.createItemFood("Compressed_biscuits", 16);
Compressed_biscuits.saturation = 1.5;
Compressed_biscuits.alwaysEdible = false;
Compressed_biscuits.wolfFood = false;
Compressed_biscuits.creativeTab = <creativetab:misc>;
Compressed_biscuits.register();

//---------------------------------------------------工具---------------------------------------------------

//精细切割机
var precision_cutting_machine = VanillaFactory.createItem("precision_cutting_machine");
precision_cutting_machine.maxStackSize = 1;
precision_cutting_machine.maxDamage = 4000;
precision_cutting_machine.register();

//工程师螺丝刀
var Engineers_screwdriver = VanillaFactory.createItem("Engineers_screwdriver");
Engineers_screwdriver.maxStackSize = 1;
Engineers_screwdriver.maxDamage = 2000;
Engineers_screwdriver.register();

//电烙铁
var electric_soldering_iron = VanillaFactory.createItem("electric_soldering_iron");
electric_soldering_iron.maxStackSize = 1;
electric_soldering_iron.maxDamage = 2000;
electric_soldering_iron.register();