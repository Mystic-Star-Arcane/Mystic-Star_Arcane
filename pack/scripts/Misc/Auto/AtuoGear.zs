import crafttweaker.item.IItemStack;
import crafttweaker.oredict.IOreDictEntry;

// 定义工具
val hammer = <immersiveengineering:tool>;
val screwdriver = <contenttweaker:engineers_screwdriver:*>.transformDamage();
val solderingIron = <contenttweaker:electric_soldering_iron:*>.transformDamage();
val wireCutters = <immersiveengineering:tool:1>;

// CRT 创建配方时，矿辞列表可能还未经过 UniDict 排序。
function preferredMetal(entry as IOreDictEntry) as IItemStack {
    for item in entry.items {
        if (item.definition.id.startsWith("thermalfoundation:")) {
            return item;
        }
    }
    return entry.firstItem;
}

// ===== 1. 木齿轮（只用木棍 + 螺丝刀） =====
var woodStick = <ore:stickWood>;
if (!woodStick.empty) {
    recipes.addShaped(<appliedenergistics2:material:40>, [
        [null, woodStick.firstItem, null],
        [woodStick.firstItem, screwdriver, woodStick.firstItem],
        [null, woodStick.firstItem, null]
    ]);
}

// ===== 2. 石/宝石齿轮（锤子 + 材料 + 螺丝刀） =====
var stoneMaterial = <minecraft:stone>;
recipes.addShaped(<thermalfoundation:material:23>, [
    [hammer, stoneMaterial, null],
    [stoneMaterial, screwdriver, stoneMaterial],
    [null, stoneMaterial, null]
]);

var emeraldMaterial = <minecraft:emerald>;
recipes.addShaped(<thermalfoundation:material:27>, [
    [hammer, emeraldMaterial, null],
    [emeraldMaterial, screwdriver, emeraldMaterial],
    [null, emeraldMaterial, null]
]);

var diamondMaterial = <ore:gemDiamond>;
if (!diamondMaterial.empty) {
    recipes.addShaped(<thermalfoundation:material:26>, [
        [hammer, diamondMaterial.firstItem, null],
        [diamondMaterial.firstItem, screwdriver, diamondMaterial.firstItem],
        [null, diamondMaterial.firstItem, null]
    ]);
}

// ===== 3. 金属齿轮（锤子 + 螺丝刀 + 电烙铁 + 线钳） =====
for ench in oreDict.entries {
    val oreName = ench.name;
    if (oreName.startsWith("gear") && !ench.empty) {
        val suffix = oreName.substring("gear".length);
        // 跳过已经手动处理的
        if (suffix == "Wood" || suffix == "Stone" || suffix == "Emerald" || suffix == "Diamond") {
            continue;
        }
        // 查找对应的锭（如 ingotIron）
        val ingot = oreDict.get("ingot" + suffix);
        if (!ingot.empty) {
            val metal = preferredMetal(ingot);
            recipes.addShaped(preferredMetal(ench), [
                [hammer, metal, null],
                [metal, screwdriver, metal],
                [solderingIron, metal, wireCutters]
            ]);
        }
    }
}
