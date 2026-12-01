#loader contenttweaker
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//---------------------------------------------------封装函数---------------------------------------------------
function regItem(name as string) {
    val item = VanillaFactory.createItem(name);
    item.maxStackSize = 64;
    item.creativeTab = <creativetab:misc>;
    item.register();
}

function regItemWithStackSize(name as string, maxStack as int) {
    val item = VanillaFactory.createItem(name);
    item.maxStackSize = maxStack;
    item.creativeTab = <creativetab:misc>;
    item.register();
}

//---------------------------------------------------物品---------------------------------------------------

// 泡沫混合物
regItem("cf_powder_fix_sand");

// 压缩下界之星
regItem("compressedetherStarnetherStar");

// 固态电
regItemWithStackSize("plasma", 16);

// 奥里哈钢粒
regItem("orichalcos_nugget");

// 残骸粉
regItem("dustDebris");

// 下界合金粉
regItem("dustNetherite");

// 压缩下界合金
regItem("compressedetherNetherite");

// 罐装裂变燃料
regItem("Canned_fissile_fuel");

// 空的防辐射罐子
regItem("Empty_defense_radiation_canister");

// 晶金座图腾
regItem("Mineralis_tuten");

// 损坏的切割刀
regItemWithStackSize("damaged_cutting_knife", 1);

// 类星体
regItem("quasar");

regItem("enrichedMineralSlag");

//信件
regItemWithStackSize("farewell_letter",1);
regItemWithStackSize("eager_letter",1);
regItemWithStackSize("brave_letter",1);
regItemWithStackSize("hope_letter",1);
regItemWithStackSize("inspire_letter",1);
regItemWithStackSize("calm_letter",1);

// 机械感应转子
regItem("mechanical_induction_rotor");

// 压缩中子
regItem("compressedetherNeutron");

// 寰宇植物学 印记
regItem("NilfheimUpgrade");
regItem("MuspelheimUpgrade");
regItem("AlfheimUpgrade");
regItem("AsgardUpgrade");

// 寰宇植物学 符文升级套件
regItem("NilfheimUpgradeincremental");
regItem("MuspelheimUpgradeincremental");
regItem("AlfheimUpgradeincremental");
regItem("AsgardUpgradeincremental");
regItem("GodUpgradeincremental");

regItem("scroll_constellation");

// 永恒奇点
regItem("combined_singularity");

// nyonio
regItemWithStackSize("nyonio", 1);

// PCB板
regItem("PCB_board");

// 空 符文
regItem("rune_null");
regItem("rune_octans");
regItem("rune_fornax");
regItem("rune_vorux");
regItem("rune_bootes");
regItem("rune_mineralis");
regItem("rune_pelotrio");
regItem("rune_gelu");
regItem("rune_ulteria");
regItem("rune_discidia");
regItem("rune_vicio");
regItem("rune_aevitas");
regItem("rune_lucerna");
regItem("rune_armara");
regItem("rune_horologium");
regItem("rune_alcara");
regItem("rune_evorsio");

//天空锭
regItem("aerialite_ingot");

//无尽之泪
regItem("infinity_nugget");

//中子物质奇点
regItem("neutron_matter_singularity");

//拉普达碎片
regItem("laputa_fragment");

//精制裸玻
regItem("refined_bare_glass");

//玻璃纤维
regItem("fiberglass");

//灌注物
regItem("Basic_compressedetherstarnetherstar");
regItem("Basic_compressedethernetherite");
regItem("Basic_compressedetherneutron");
regItem("Basic_compressedcarbon");
regItem("Basic_compressedredstone");
regItem("Basic_compresseddiamond");
regItem("Basic_compressedobsidian");

regItem("Advanced_compressedetherstarnetherstar");
regItem("Advanced_compressedethernetherite");
regItem("Advanced_compressedetherneutron");
regItem("Advanced_compressedcarbon");
regItem("Advanced_compressedredstone");
regItem("Advanced_compresseddiamond");
regItem("Advanced_compressedobsidian");

regItem("Elite_compressedetherstarnetherstar");
regItem("Elite_compressedethernetherite");
regItem("Elite_compressedetherneutron");
regItem("Elite_compressedcarbon");
regItem("Elite_compressedredstone");
regItem("Elite_compresseddiamond");
regItem("Elite_compressedobsidian");

regItem("Ultimate_compressedetherstarnetherstar");
regItem("Ultimate_compressedethernetherite");
regItem("Ultimate_compressedetherneutron");
regItem("Ultimate_compressedcarbon");
regItem("Ultimate_compressedredstone");
regItem("Ultimate_compresseddiamond");
regItem("Ultimate_compressedobsidian");

//未成形焦黑砖
regItem("unshaped_seared_brick");

//未装配的电解核心
regItem("unassembled_electrolytic_core");

//工程师工具箱
regItem("enginee_s_toolbox");

//金属棒
regItem("electrumflux_stick");
regItem("gold_stick");
regItem("copper_stick");
regItem("silver_stick");
regItem("lead_stick");
regItem("nickel_stick");
regItem("platinum_stick");
regItem("iridium_stick");
regItem("mithril_stick");
regItem("electrum_stick");
regItem("invar_stick");
regItem("bronze_stick");
regItem("constantan_stick");
regItem("signalum_stick");
regItem("lumium_stick");
regItem("enderium_stick");
regItem("tin_stick");

//初级炭材料
regItem("basic_carbon_material");

//成型初级炭
regItem("shaped_basic_carbon");

//冶金猪金丹
regItemWithStackSize("metallurgy_pig_golden_elixir",1);

//燃烧的怨恨
regItem("burning_resentment");

//
regItem("coal_gangue");