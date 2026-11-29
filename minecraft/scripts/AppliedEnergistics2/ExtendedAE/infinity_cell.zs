/*
recipes.addShaped( ,[[,,],[,,],[,,]]);

recipes.addShapeless("", , [
    
]);
*/

//无限水单元
recipes.addShaped(<extendedae:infinity_cell>.withTag({r: {FluidName: "water", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}) * 1,[[<appliedenergistics2:quartz_glass>,<minecraft:redstone>,<appliedenergistics2:quartz_glass>],[<minecraft:redstone>,<cookingforblockheads:sink>,<minecraft:redstone>],[<farmers_future_delight:netherite_ingot>,<farmers_future_delight:amethyst_shard>,<farmers_future_delight:netherite_ingot>]]);

recipes.addShapeless("extendedaeinfinitycellwithTagrFluidNamewaterCraft0asbyteCnt1aslongCount0asbyteReq0aslongtf", <extendedae:infinity_cell>.withTag({r: {FluidName: "water", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}), [
   <appliedenergistics2:material:39>,<cookingforblockheads:sink>
]);

recipes.addShapeless("extendedaeinfinitycellwithTagrFluidNamewaterCraft0asbyteCnt1aslongCount0asbyteReq0aslongtf2", <extendedae:infinity_cell>.withTag({r: {FluidName: "water", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}), [
   <appliedenergistics2:material:39>,<extendedae:infinity_cell>.withTag({r: {FluidName: "water", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}).reuse()
]);

//无限圆石单元
recipes.addShaped(<extendedae:infinity_cell>.withTag({r: {Craft: 0 as byte, Cnt: 1 as long, id: "minecraft:cobblestone", Count: 1, Damage: 0 as short, Req: 0 as long}, t: "i"}) ,[[<appliedenergistics2:quartz_glass>,<minecraft:redstone>,<appliedenergistics2:quartz_glass>],[<minecraft:redstone>,<nuclearcraft:cobblestone_generator_dense>,<minecraft:redstone>],[<farmers_future_delight:netherite_ingot>,<farmers_future_delight:amethyst_shard>,<farmers_future_delight:netherite_ingot>]]);

recipes.addShapeless("extendedaeinfinitycellwithTagrCraft0asbyteCnt1aslongCount1idminecraftcobblestoneDamage0asshortReq0aslongti", <extendedae:infinity_cell>.withTag({r: {Craft: 0 as byte, Cnt: 1 as long, Count: 1, id: "minecraft:cobblestone", Damage: 0 as short, Req: 0 as long}, t: "i"}), [
    <appliedenergistics2:material:39>,<nuclearcraft:cobblestone_generator_dense>
]);

//无限熔岩单元
recipes.addShaped(<extendedae:infinity_cell>.withTag({r: {FluidName: "lava", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}) * 1,[[<appliedenergistics2:quartz_glass>,<minecraft:redstone>,<appliedenergistics2:quartz_glass>],[<minecraft:redstone>,<thermalexpansion:machine:6>.withTag({RSControl: 0 as byte, Facing: 3 as byte, Energy: 0, SideCache: [1, 1, 2, 2, 2, 2] as byte[] as byte[], Level: 4 as byte}),<minecraft:redstone>],[<farmers_future_delight:netherite_ingot>,<farmers_future_delight:amethyst_shard>,<farmers_future_delight:netherite_ingot>]]);

recipes.addShapeless("extendedaeinfinitycellwithTagrFluidNamelavaCraft0asbyteCnt1aslongCount0asbyteReq0aslongtf", <extendedae:infinity_cell>.withTag({r: {FluidName: "lava", Craft: 0 as byte, Cnt: 1 as long, Count: 0 as byte, Req: 0 as long}, t: "f"}), [
   <appliedenergistics2:material:39>,<thermalexpansion:machine:6>.withTag({RSControl: 0 as byte, Facing: 3 as byte, Energy: 0, SideCache: [1, 1, 2, 2, 2, 2] as byte[] as byte[], Level: 4 as byte})
]);

//无限硫磺单元
recipes.addShaped( <extendedae:infinity_cell>.withTag({r: {Craft: 0 as byte, Cnt: 1 as long, Count: 1, id: "thermalfoundation:material", Damage: 771 as short, Req: 0 as long}, t: "i"}),[[<appliedenergistics2:quartz_glass>,<minecraft:redstone>,<appliedenergistics2:quartz_glass>],[<minecraft:redstone>,<thermalfoundation:material:771>,<minecraft:redstone>],[<farmers_future_delight:netherite_ingot>,<thermalfoundation:material:892>,<farmers_future_delight:netherite_ingot>]]);