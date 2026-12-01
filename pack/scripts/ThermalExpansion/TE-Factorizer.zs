import mods.thermalexpansion.Factorizer;

/*公式处理器
拆分 输入，输出
mods.thermalexpansion.Factorizer.addRecipeSplit(, );
合并
mods.thermalexpansion.Factorizer.addRecipeCombine(, );
*/


mods.thermalexpansion.Factorizer.addRecipeSplit(<torchmaster:mega_torch>, <minecraft:torch> * 9);
mods.thermalexpansion.Factorizer.addRecipeCombine(<minecraft:torch> * 9, <torchmaster:mega_torch>);
mods.thermalexpansion.Factorizer.addRecipeSplit(<thaumcraft:metal_brass>, <thaumcraft:ingot:2> * 9);
mods.thermalexpansion.Factorizer.addRecipeCombine(<thaumcraft:ingot:2> * 9, <thaumcraft:metal_brass>);