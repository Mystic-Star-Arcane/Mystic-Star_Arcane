#priority 5555
#loader crafttweaker reloadable

import crafttweaker.event.PlayerRightClickItemEvent;
import crafttweaker.player.IPlayer;
import crafttweaker.world.IWorld;
import crafttweaker.world.IBlockPos;
import crafttweaker.util.IAxisAlignedBB;

events.onPlayerRightClickItem(function(event as PlayerRightClickItemEvent) {
    if (isNull(event.player)) return;
    if (isNull(event.item)) return;
    if (event.item.definition.id != "forbiddenmagicre:purifying_shovel") return;

    val player = event.player;
    val world = event.world;
    if (world.remote) return;

    // ========== 清除实体 ==========
    val pos = player.position;
    val aabb = IAxisAlignedBB.create(
        pos.x - 10, pos.y - 10, pos.z - 10,
        pos.x + 10, pos.y + 10, pos.z + 10
    );
    val entities = world.getEntitiesWithinAABB(aabb);
    val targetEntityIds = [
        "thaumcraft:taintseed",
        "thaumcraft:taintseedprime",
        "thaumcraft:taintcrawler"
    ];
    for entity in entities {
        if (isNull(entity)) continue;
        if (isNull(entity.definition)) continue;
        val entityId = entity.definition.id;
        if (targetEntityIds has entityId) {
            entity.attackEntityFrom(<damagesource:outOfWorld>, 1000);
        }
    }

    // ========== 替换方块 ==========
    val x1 = (player.x - 10) as int;
    val y1 = (player.y - 10) as int;
    val z1 = (player.z - 10) as int;
    val x2 = (player.x + 10) as int;
    val y2 = (player.y + 10) as int;
    val z2 = (player.z + 10) as int;

    for a in x1 .. x2 {
        for b in y1 .. y2 {
            for c in z1 .. z2 {
                val currentPos = IBlockPos.create(a, b, c);
                val blockState = world.getBlockState(currentPos);
                val blockId = blockState.block.definition.id;

                if (blockId == "thaumcraft:taint_log") {
                    world.setBlockState(<blockstate:minecraft:dirt>, currentPos);
                } else if (blockId == "thaumcraft:taint_rock") {
                    world.setBlockState(<blockstate:thaumcraft:stone_porous>, currentPos);
                } else if (blockId == "thaumcraft:taint_soil") {
                    world.setBlockState(<blockstate:minecraft:dirt>, currentPos);
                } else if (blockId == "thaumcraft:taint_fibre") {
                    world.setBlockState(<blockstate:minecraft:tallgrass>, currentPos);
                } else if (blockId == "thaumcraft:taint_crust") {
                    world.setBlockState(<blockstate:minecraft:dirt>, currentPos);
                } else if (blockId == "thaumcraft:taint_geyser") {
                    world.setBlockState(<blockstate:minecraft:dirt>, currentPos);
                } else if (blockId == "thaumcraft:taint_feature") {
                    world.setBlockState(<blockstate:minecraft:dirt>, currentPos);
                }
            }
        }
    }

    player.sendStatusMessage("腐化已消退", true);
});