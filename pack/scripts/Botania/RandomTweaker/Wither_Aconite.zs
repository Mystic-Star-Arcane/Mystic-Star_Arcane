// ===================== 声明和导包 =====================
#loader contenttweaker
import mods.contenttweaker.VanillaFactory; 
import mods.randomtweaker.cote.ISubTileEntityGenerating;
import mods.randomtweaker.cote.Update;

// ===================== 属性配置 =====================
//花的注册名
val flowerId = "wither_aconite";
//魔力槽颜色
val flowerColor = 0x17110e;
//最大魔力
val maxManaValue = 1200000;
//工作周期
val checkInterval = 20;
// 核心检测半径（精确距离）
val targetDetectDistance = 1.5;
// 粗筛半径（快速过滤用）
val quickFilterRadius = 2;
// 目标检测物品
val targetItemId = "minecraft:nether_star";

// ===================== 创建魔法花实例 =====================
var wither_aconite as ISubTileEntityGenerating = VanillaFactory.createSubTileGenerating(flowerId, flowerColor);
wither_aconite.setMaxMana(maxManaValue);

// ===================== 每刻更新事件 =====================
wither_aconite.onUpdate = function(subtile, world, pos) {
    if (isNull(subtile)) {
        return;
    }
    if (isNull(world)) {
        return;
    }
    
    var currentTime = 0;
    if (!isNull(subtile.data.time)) {
        currentTime = subtile.data.time.asInt();
    }
    currentTime = currentTime + 1;
    
    if (currentTime % checkInterval != 0) {
        subtile.updateCustomData({time: currentTime});
        return;
    }
    subtile.updateCustomData({time: 0});

    val itemEntities = world.getEntityItems();
    var targetItemEnt = null;
    var ei = 0;
    while (ei < itemEntities.length) {
        val itemEnt = itemEntities[ei];
        ei = ei + 1;
        
        if (!isNull(itemEnt)) {
            val entX = itemEnt.x;
            val entY = itemEnt.y;
            val entZ = itemEnt.z;
            val posX = pos.x;
            val posY = pos.y;
            val posZ = pos.z;
            
            if (entX >= posX - quickFilterRadius && entX <= posX + quickFilterRadius) {
                if (entY >= posY - quickFilterRadius && entY <= posY + quickFilterRadius) {
                    if (entZ >= posZ - quickFilterRadius && entZ <= posZ + quickFilterRadius) {
                        if (!isNull(itemEnt.item)) {
                            if (!isNull(itemEnt.item.definition)) {
                                if (itemEnt.item.definition.id == targetItemId) {
                                    var dx = entX - posX;
                                    if (dx < 0) {
                                        dx = -dx;
                                    }
                                    var dy = entY - posY;
                                    if (dy < 0) {
                                        dy = -dy;
                                    }
                                    var dz = entZ - posZ;
                                    if (dz < 0) {
                                        dz = -dz;
                                    }
                                    
                                    if (dx <= targetDetectDistance && dy <= targetDetectDistance && dz <= targetDetectDistance) {
                                        targetItemEnt = itemEnt;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    if (!isNull(targetItemEnt)) {
        val currMana = subtile.getMana();
        val needAdd = maxManaValue - currMana;
        if (needAdd > 0) {
            subtile.addMana(needAdd);
            world.removeEntity(targetItemEnt);
        }
    }
};

// ===================== 注册 =====================
wither_aconite.register();