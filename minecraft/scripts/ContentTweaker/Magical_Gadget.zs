#loader contenttweaker
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;
import mods.contenttweaker.Commands;
//救援平台
var RescuePlatform = VanillaFactory.createItem("rescue_platform");
RescuePlatform.maxStackSize = 1;
RescuePlatform.creativeTab = <creativetab:misc>;
RescuePlatform.itemRightClick = function(stack, world, player, hand) {
    Commands.call("fill ~10 ~-10 ~10 ~-10 ~-10 ~-10 minecraft:glass 0 replace air", player, world);
    stack.shrink(1);
    return "SUCCESS";
};
RescuePlatform.register();
//穹顶平台
var DomePlatform = VanillaFactory.createItem("dome_platform");
DomePlatform.maxStackSize = 1;
DomePlatform.creativeTab = <creativetab:misc>;
DomePlatform.itemRightClick = function(stack, world, player, hand) {
    Commands.call("fill ~50 319 ~50 ~-50 319 ~-50 minecraft:glass 0 replace air", player, world);
    stack.shrink(1);
    return "SUCCESS";
};
DomePlatform.register();
//辐射清除
var RC = VanillaFactory.createItem("radiation_cleaner");
RC.maxStackSize = 1;
RC.creativeTab = <creativetab:misc>;
RC.itemRightClick = function(stack, world, player, hand) {
    if (world.remote) {
        return "SUCCESS";
    }
    
    Commands.call("mek radiation removeAll", player, world);
    Commands.call("mek radiation heal @s", player, world);
    player.sendStatusMessage("辐射已清除，辐射若仍然存在请检查是否持续泄露", true);
    return "SUCCESS";
};
RC.register();
//虚空传送器
var Void_Teleporter = VanillaFactory.createItem("Void_Teleporter");
Void_Teleporter.maxStackSize = 1;
Void_Teleporter.creativeTab = <creativetab:misc>;
Void_Teleporter.itemRightClick = function(stack, world, player, hand) {
    if (world.remote) {
        return "SUCCESS";
    }
    
    var currentDim = world.dimension;
    var message = "";
    
    if (currentDim == 43) {
        Commands.call("forge setdimension @p 0", player, world);
        message = "已离开虚空";
    } else {
        Commands.call("forge setdimension @p 43", player, world);
        message = "已莅临虚空";
    }
    
    player.sendStatusMessage(message, true);
    return "SUCCESS";
};
Void_Teleporter.register();