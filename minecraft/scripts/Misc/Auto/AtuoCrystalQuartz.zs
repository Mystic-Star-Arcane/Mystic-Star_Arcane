import mods.thermalexpansion.Pulverizer;
import mods.nuclearcraft.Manufactory;
import mods.appliedenergistics2.Grinder;
import mods.ic2.BlockCutter;
import crafttweaker.item.IItemDefinition;

//———————————————————————————— 自动矿物辞典 ————————————————————————————

// ！！ 唯一需要维护的地方：变种名称列表（首字母大写） ！！
val variants = ["Flux", "Mana" ,"Chemical" ,"Liquid"];

val allItems = game.items;

for item in allItems {
    var id = item.id;
    if (id.startsWith("ae2_meteorite_addon:") || id.startsWith("contenttweaker:")) {
        var name = id.substring(id.indexOf(":") + 1);
        var stack = item.makeStack(0);
        
        // 自动匹配变种（不区分大小写）
        var matchedVariant = "";
        for v in variants {
            if (name.contains(v.toLowerCase())) {
                matchedVariant = v;
                break;
            }
        }
        if (matchedVariant == "") continue;
        var lower = matchedVariant.toLowerCase();
        
        // 识别类型前缀
        var prefix = "";
        if (name == lower + "_quartz") {
            prefix = "crystalQuartz";
        } else if (name.contains("_dust")) {
            prefix = "dustcrystalQuartz";
        } else if (name.contains("_block")) {
            prefix = "blockcrystalQuartz";
        } else if (name.contains("purified")) {
            prefix = "crystalQuartzPure";
        } else if (name.contains("charged")) {
            prefix = "crystalQuartzCharged";
        } else {
            continue;
        }
        
        // 添加专属矿物辞典
        oreDict.get(prefix + matchedVariant).add(stack);
        
        // 添加到 all 系列
        var allName = "allcrystalQuartz" + matchedVariant;
        if (name == lower + "_quartz" || 
            name == "purified_" + lower + "_quartz_crystal" || 
            name == lower + "_quartz_charged") {
            oreDict.get(allName).add(stack);
        }
    }
}

//———————————————————————————— 自动配方 ————————————————————————————

for ench in oreDict.entries 
{
    var oreName = ench.name;
    var enchGear = ench.firstItem;
    if (oreName.startsWith("crystalQuartz")) 
    {
        var suffix = oreName.substring("crystalQuartz".length);
        var dust = oreDict.get("dustcrystalQuartz" + suffix);
        var block = oreDict.get("blockcrystalQuartz" + suffix);
        var pure = oreDict.get("crystalQuartzPure" + suffix);
        if (!dust.empty) {
            //打粉机-石英水晶-石英水晶粉
            mods.ic2.Macerator.addRecipe(dust.firstItem, enchGear);
            //粉碎机-石英水晶-石英水晶粉
            mods.mekanism.crusher.addRecipe(enchGear, dust.firstItem);
            //磨粉机-石英水晶-石英水晶粉
            mods.thermalexpansion.Pulverizer.addRecipe(dust.firstItem, enchGear, 4000);
            //磨石-石英水晶-石英水晶粉
            Grinder.addRecipe(dust.firstItem, enchGear, 4);
            //小制造机-石英水晶-石英水晶粉
            mods.nuclearcraft.Manufactory.addRecipe(enchGear, dust.firstItem);
        }
        if (!block.empty) 
        {
            //块-石英水晶
            recipes.addShapeless(enchGear * 4,[block.firstItem]);
            //石英水晶-块
            recipes.addShaped(block.firstItem,
            [
                [enchGear,enchGear],
                [enchGear,enchGear]
            ]
            );
            if (!pure.empty) 
            {
                //高纯石英水晶-块
                recipes.addShaped(block.firstItem,
                [
                    [pure.firstItem,pure.firstItem,pure.firstItem],
                    [pure.firstItem,null,pure.firstItem],
                    [pure.firstItem,pure.firstItem,pure.firstItem]
                ]);
            }
        }
        if (!pure.empty) 
        {
            //离心机-石英水晶-高纯石英水晶
            mods.threng.Centrifuge.addRecipe(pure.firstItem * 2, enchGear);
            //富集仓-石英水晶粉-高纯石英水晶
            mods.mekanism.enrichment.addRecipe(enchGear, pure.firstItem);
            //分块切割机-石英水晶-高纯石英水晶
            mods.ic2.BlockCutter.addRecipe(pure.firstItem * 2, enchGear, 5);

            if (!dust.empty) {
                //富集仓-石英水晶粉-高纯石英水晶
                mods.mekanism.enrichment.addRecipe(dust.firstItem, pure.firstItem);
                mods.mekanism.crusher.addRecipe(pure.firstItem * 2, dust.firstItem);
            }
        }
        
    }
}