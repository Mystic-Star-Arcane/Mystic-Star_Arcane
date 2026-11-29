import crafttweaker.item.IItemStack;
import mods.fallingalchemy.FallingAlchemy;
import mods.fallingalchemy.ConsumedItem;

// ===================== 工具函数 =====================
function getItemIdentifier(item as IItemStack) as string {
    val itemId = item.definition.id.replace(":", "_").replace("/", "_");
    val meta = item.damage != 0 ? "_" + item.damage : "";
    return itemId + meta;
}

// ===================== 核心封装函数 =====================
function registerFallingAlchemyRecipe(
    fallBlock as IItemStack,
    consumeItem1 as IItemStack,
    consumeItem1Count as int,
    consumeItem2 as IItemStack,
    consumeItem2Count as int,
    outputItem as IItemStack,
    singleProcess as bool,
    detectRadius as double,
    successChance as double,
    keepBlockChance as double,
    priority as int
) {
    // ===================== 自动生成配方名 =====================
    val item1Id = getItemIdentifier(consumeItem1);
    val item2Id = getItemIdentifier(consumeItem2);
    val outputId = getItemIdentifier(outputItem);
    val outputCount = outputItem.amount > 1 ? "_" + outputItem.amount : "";
    
    val recipeName = "fallingalchemy_" 
        + item1Id + "_" + consumeItem1Count + "_" 
        + item2Id + "_" + consumeItem2Count + "_" 
        + outputId + outputCount;

    // ===================== 配方注册逻辑 =====================
    val consumeA = FallingAlchemy.createConsumedItem(consumeItem1, consumeItem1Count, false, false);
    val consumeB = FallingAlchemy.createConsumedItem(consumeItem2, consumeItem2Count, false, false);

    FallingAlchemy.addConversion(fallBlock, [consumeA, consumeB], [outputItem])
        .setRadius(detectRadius)
        .setSuccessChance(successChance)
        .setKeepBlockChance(keepBlockChance)
        .setPriority(priority)
        .setSingle(singleProcess)
        .register(recipeName);
}

// ===================== 配方注册 =====================
//registerFallingAlchemyRecipe(掉落的方块, 输入1, 数量, 输入2, 数量, 输出, 单次合成, 检测半径, 成功率, 方块保留率, 优先级);
