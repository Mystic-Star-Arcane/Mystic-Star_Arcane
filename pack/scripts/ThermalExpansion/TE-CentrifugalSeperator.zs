import mods.thermalexpansion.Centrifuge;

/*离心机
mods.thermalexpansion.Centrifuge.addRecipe(WeightedItemStack[] outputs, IItemStack input, ILiquidStack fluid, int energy);
mods.thermalexpansion.Centrifuge.addRecipe([(<minecraft:gold_ingot> * 5) % 10, <minecraft:iron_ingot> % 50], <minecraft:gold_ore>, <liquid:lava>, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([()] , , , );
*/

mods.thermalexpansion.Centrifuge.addRecipe([(<minecraft:glowstone_dust> * 10) %35,(<minecraft:redstone> * 10) %35,(<minecraft:quartz> * 8) %35,<appliedenergistics2:material> * 6],<contenttweaker:enrichedmineralslag>, null, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:10>)] , <minecraft:rotten_flesh>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:11>)] , <minecraft:beef>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:12>)] , <minecraft:chicken>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:13>)] , <minecraft:porkchop>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:14>)] , <minecraft:mutton>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:15>)] , <minecraft:rabbit>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:20>)] , <minecraft:fish>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:21>)] , <minecraft:fish:1>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:22>)] , <minecraft:fish:2>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<tconstruct:edible:23>)] , <minecraft:fish:3>, <liquid:blood> * 20, 2000);
mods.thermalexpansion.Centrifuge.addRecipe([(<minecraft:redstone>* 3),(<minecraft:redstone>) %20] ,<thermalfoundation:ore_fluid:2>, null, 2000);