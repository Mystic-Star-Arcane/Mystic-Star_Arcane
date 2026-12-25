import mods.cogwork_bridge_crafts_additions.TeslaCoil;
import mods.cogwork_bridge_crafts_additions.RollingMill;
/*其他用法（默认不执行）：
TeslaCoil.addRecipe(<minecraft:diamond>, <minecraft:coal:0>, 500000);
TeslaCoil.removeRecipe(<cogwork_bridge_crafts_additions:electrum_nugget>);
RollingMill.removeByInput(<minecraft:paper>);
RollingMill.removeAll();
TeslaCoil.removeAll();  // 只清除材料转换，不关闭 FE 充电。
*/

// 特斯拉线圈
/*
TeslaCoil.addRecipe(输出, 输入, 总能量, 最大功率);
TeslaCoil.addRecipe(, , , 360);
*/
TeslaCoil.addRecipe(<redstonearsenal:material:32>, <ore:ingotElectrum>, 36000, 360);
TeslaCoil.addRecipe(<redstonearsenal:material:64>, <ore:nuggetElectrum>, 4000, 360);
TeslaCoil.addRecipe(<redstonearsenal:material:96>, <ore:gearElectrum>, 144000, 360);
TeslaCoil.addRecipe(<redstonearsenal:material:128>, <ore:plateElectrum>, 36000, 360);
TeslaCoil.addRecipe(<redstonearsenal:storage>, <ore:blockElectrum>, 324000, 360);
TeslaCoil.addRecipe(<contenttweaker:electrumflux_stick>, <ore:stickElectrum>, 18000, 360);

// 轧机
/*
RollingMill.addRecipe(输出, 输入);
RollingMill.addRecipe(, );
*/


