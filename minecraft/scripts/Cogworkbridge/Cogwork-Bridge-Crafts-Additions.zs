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
TeslaCoil.addRecipe(<contenttweaker:plasma>, <mekanism:emptycrystals>, 1000000, 2000);


// 轧机
/*
RollingMill.addRecipe(输出, 输入);
RollingMill.addRecipe(, );
*/
RollingMill.addRecipe(<contenttweaker:electrumflux_stick>, <redstonearsenal:material:32>);
RollingMill.addRecipe(<contenttweaker:silver_stick>, <thermalfoundation:material:130>);
RollingMill.addRecipe(<contenttweaker:lead_stick>, <thermalfoundation:material:131>);
RollingMill.addRecipe(<contenttweaker:nickel_stick>, <thermalfoundation:material:133>);
RollingMill.addRecipe(<contenttweaker:iridium_stick>, <thermalfoundation:material:135>);
RollingMill.addRecipe(<contenttweaker:mithril_stick>, <thermalfoundation:material:136>);
RollingMill.addRecipe(<contenttweaker:invar_stick>, <thermalfoundation:material:162>);
RollingMill.addRecipe(<contenttweaker:bronze_stick>, <thermalfoundation:material:163>);
RollingMill.addRecipe(<contenttweaker:constantan_stick>, <thermalfoundation:material:164>);
RollingMill.addRecipe(<contenttweaker:signalum_stick>, <thermalfoundation:material:165>);
RollingMill.addRecipe(<contenttweaker:lumium_stick>, <thermalfoundation:material:166>);
RollingMill.addRecipe(<contenttweaker:platinum_stick>, <thermalfoundation:material:134>);
RollingMill.addRecipe(<contenttweaker:enderium_stick>, <thermalfoundation:material:167>);
RollingMill.addRecipe(<contenttweaker:tin_stick>, <thermalfoundation:material:129>);

