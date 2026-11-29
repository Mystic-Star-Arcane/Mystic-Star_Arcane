#loader postinit crafttweaker reloadable
#priority 24

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.Sync;
import crafttweaker.block.IBlockState;
import crafttweaker.item.IItemStack;

// ===================== 核心封装函数 =====================
/**
 * 机器成型时自动替换控制器方块
 * @param machineName     机器注册名
 * @param targetBlock     替换后的目标方块
 * @param targetMeta      目标方块的 Meta 值
 */
function relocateRecipe(
    machineName as string,
    targetBlock as IItemStack,
    targetMeta as int
) {

    MMEvents.onStructureFormed(machineName, function(event as MachineStructureFormedEvent) {
        Sync.addSyncTask(function() {
            val controller = event.controller;
            val world = controller.world;
            val pos = controller.pos;
            
            if (!world.remote) {
                val targetState = targetBlock.asBlock().definition.getStateFromMeta(targetMeta);
                world.setBlockState(targetState, pos);
            }
        });
    });
}

// ===================== 配方注册区 =====================
// 格式：relocateRecipe("机器名", <替换后方块>, 目标Meta)
//relocateRecipe("", , );
relocateRecipe("astralsorceryblockaltar1", <astralsorcery:blockaltar>, 1);
relocateRecipe("astralsorceryblockaltar2", <astralsorcery:blockaltar>, 2);
relocateRecipe("astralsorceryblockaltar3", <astralsorcery:blockaltar>, 3);
relocateRecipe("astralsorceryblockaltar4", <modularmachinery:blockcasing>, 0);
relocateRecipe("astralsorceryblockstarlightinfuser", <astralsorcery:blockstarlightinfuser>, 0);
relocateRecipe("astralsorceryblockattunementaltar", <astralsorcery:blockattunementaltar>, 0);
relocateRecipe("astralsorceryblockritualpedestal", <astralsorcery:blockritualpedestal>, 0);
relocateRecipe("astralsorceryblockritualpedestal_controllerpro", <astralsorcery:blockritualpedestal>, 0);
relocateRecipe("DistillationTowerHelp", <immersiveengineering:metal_device1>, 6);
relocateRecipe("CrudeBlastFurnaceHelp", <immersiveengineering:stone_decoration>, 1);
relocateRecipe("RefineryHelp", <immersiveengineering:metal_decoration0>, 5 );
relocateRecipe("ExcavatorHelp", <immersiveengineering:metal_decoration0>, 5);
relocateRecipe("ImprovedBlastFurnaceHelp", <immersiveengineering:stone_decoration>, 2);
relocateRecipe("ArcFurnaceHelp", <immersiveengineering:metal_decoration0>, 3);
relocateRecipe("DieselGeneratorHelp", <immersiveengineering:metal_decoration0>, 7);
relocateRecipe("IndustrialSqueezerHelp", <immersiveengineering:metal_device1>, 6);
relocateRecipe("IndustrialFermenterHelp", <immersiveengineering:metal_device1>, 6);
relocateRecipe("PumpjackHelp", <immersiveengineering:metal_device1>, 6);
relocateRecipe("MixerHelp", <immersiveengineering:metal_device1>, 6);
relocateRecipe("AlloyKilnHelp", <immersiveengineering:stone_decoration>, 10);
relocateRecipe("CrusherHelp", <immersiveengineering:metal_decoration0>, 4);
relocateRecipe("CokeOvenHelp", <immersiveengineering:stone_decoration>, 0);