#modloaded arcane_core appliedenergistics2 thermalfoundation mekanism mekanism_extras nuclearcraft

import crafttweaker.item.IItemStack;

val memory as IItemStack[] = [
    <arcane_core:compute_memory>, <arcane_core:compute_memory_4k>, <arcane_core:compute_memory_16k>, <arcane_core:compute_memory_64k>,
    <arcane_core:compute_memory_256k>, <arcane_core:compute_memory_1024k>, <arcane_core:compute_memory_4096k>, <arcane_core:compute_memory_16384k>
];
val gpus as IItemStack[] = [
    <arcane_core:compute_gpu>, <arcane_core:compute_gpu_4k>, <arcane_core:compute_gpu_16k>, <arcane_core:compute_gpu_64k>,
    <arcane_core:compute_gpu_256k>, <arcane_core:compute_gpu_1024k>, <arcane_core:compute_gpu_4096k>, <arcane_core:compute_gpu_16384k>
];
val motherboards as IItemStack[] = [
    <arcane_core:compute_motherboard>, <arcane_core:compute_motherboard_4k>, <arcane_core:compute_motherboard_16k>, <arcane_core:compute_motherboard_64k>,
    <arcane_core:compute_motherboard_256k>, <arcane_core:compute_motherboard_1024k>, <arcane_core:compute_motherboard_4096k>, <arcane_core:compute_motherboard_16384k>
];
val heatsinks as IItemStack[] = [
    <arcane_core:compute_heatsink>, <arcane_core:compute_heatsink_4k>, <arcane_core:compute_heatsink_16k>, <arcane_core:compute_heatsink_64k>,
    <arcane_core:compute_heatsink_256k>, <arcane_core:compute_heatsink_1024k>, <arcane_core:compute_heatsink_4096k>, <arcane_core:compute_heatsink_16384k>
];
val ducts as IItemStack[] = [
    <arcane_core:compute_air_duct>, <arcane_core:compute_air_duct_4k>, <arcane_core:compute_air_duct_16k>, <arcane_core:compute_air_duct_64k>,
    <arcane_core:compute_air_duct_256k>, <arcane_core:compute_air_duct_1024k>, <arcane_core:compute_air_duct_4096k>, <arcane_core:compute_air_duct_16384k>
];

// Upgrade materials, in order from the second tier to the eighth tier.
val alloys as IItemStack[] = [
    <mekanism:enrichedalloy>, <mekanism:reinforcedalloy>, <mekanism:atomicalloy>, <mekanism_extras:alloy_radiance>,
    <mekanism_extras:alloy_thermonuclear>, <mekanism_extras:alloy_shining>, <mekanism_extras:alloy_spectrum>
];
val plates as IItemStack[] = [
    <thermalfoundation:material:320>, <thermalfoundation:material:352>, <thermalfoundation:material:354>,
    <thermalfoundation:material:357>, <thermalfoundation:material:358>, <thermalfoundation:material:359>, <thermalfoundation:material:359>
];

val copper = <thermalfoundation:material:320>;
val aluminum = <thermalfoundation:material:324>;
val silver = <thermalfoundation:material:322>;
val tinSolder = <ore:nuggetTin>;
val steel = <ore:ingotSteel>;
val grille = <minecraft:iron_bars>;
val copperTube = <nuclearcraft:heat_exchanger_tube_copper>;
val hardCarbonTube = <nuclearcraft:heat_exchanger_tube_hard_carbon>;
val thermoconductingTube = <nuclearcraft:heat_exchanger_tube_thermoconducting>;
val heatExchangerBaffle = <nuclearcraft:heat_exchanger_baffle>;
val copperHeatSink = <nuclearcraft:solid_fission_sink:15>;
val waterHeatSink = <nuclearcraft:solid_fission_sink>;
val cryotheumHeatSink = <nuclearcraft:solid_fission_sink2:15>;
val nitrogenHeatSink = <nuclearcraft:solid_fission_sink2:12>;
val heliumHeatSink = <nuclearcraft:solid_fission_sink2:13>;
val calculation = <appliedenergistics2:material:23>;
val engineering = <appliedenergistics2:material:24>;
val logic = <appliedenergistics2:material:22>;
val certus = <appliedenergistics2:material:0>;
val fluix = <appliedenergistics2:material:7>;
val silicon = <appliedenergistics2:material:5>;
val redstone = <minecraft:redstone>;

function addElectronicsUpgrade(id as string, output as IItemStack, previous as IItemStack, alloy as IItemStack, plate as IItemStack, processor as IItemStack) {
    recipes.addShaped(id, output, [[plate, processor, plate], [previous, alloy, previous], [plate, previous, plate]]);
}

recipes.addShaped("arcane_compute_memory_1k", memory[0], [[copper, calculation, copper], [certus, redstone, certus], [copper, certus, copper]]);
recipes.addShaped("arcane_compute_gpu_1k", gpus[0], [[copper, engineering, copper], [fluix, redstone, fluix], [copper, fluix, copper]]);
recipes.addShaped("arcane_compute_motherboard_1k", motherboards[0], [[copper, logic, copper], [silicon, redstone, silicon], [copper, silicon, copper]]);
recipes.addShaped("arcane_compute_heatsink_basic", heatsinks[0], [
    [aluminum, null, aluminum],
    [aluminum, null, aluminum],
    [tinSolder, copper, tinSolder]
]);
recipes.addShaped("arcane_compute_air_duct_basic", ducts[0], [[aluminum, grille, aluminum], [aluminum, steel, aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_4k", memory[1], memory[0], alloys[0], plates[0], calculation);
addElectronicsUpgrade("arcane_compute_gpu_4k", gpus[1], gpus[0], alloys[0], plates[0], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_4k", motherboards[1], motherboards[0], alloys[0], plates[0], logic);
recipes.addShaped("arcane_compute_heatsink_advanced", heatsinks[1], [
    [aluminum, copper, aluminum],
    [copperTube, heatsinks[0], copperTube],
    [null, alloys[0], null]
]);
recipes.addShaped("arcane_compute_air_duct_advanced", ducts[1], [[aluminum, grille, aluminum], [plates[0], ducts[0], plates[0]], [aluminum, alloys[0], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_16k", memory[2], memory[1], alloys[1], plates[1], calculation);
addElectronicsUpgrade("arcane_compute_gpu_16k", gpus[2], gpus[1], alloys[1], plates[1], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_16k", motherboards[2], motherboards[1], alloys[1], plates[1], logic);
recipes.addShaped("arcane_compute_heatsink_elite", heatsinks[2], [
    [silver, copperHeatSink, silver],
    [copperTube, heatsinks[1], copperTube],
    [null, alloys[1], null]
]);
recipes.addShaped("arcane_compute_air_duct_elite", ducts[2], [[aluminum, grille, aluminum], [plates[1], ducts[1], plates[1]], [aluminum, alloys[1], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_64k", memory[3], memory[2], alloys[2], plates[2], calculation);
addElectronicsUpgrade("arcane_compute_gpu_64k", gpus[3], gpus[2], alloys[2], plates[2], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_64k", motherboards[3], motherboards[2], alloys[2], plates[2], logic);
recipes.addShaped("arcane_compute_heatsink_ultimate", heatsinks[3], [
    [plates[2], waterHeatSink, plates[2]],
    [hardCarbonTube, heatsinks[2], hardCarbonTube],
    [null, alloys[2], null]
]);
recipes.addShaped("arcane_compute_air_duct_ultimate", ducts[3], [[aluminum, grille, aluminum], [plates[2], ducts[2], plates[2]], [aluminum, alloys[2], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_256k", memory[4], memory[3], alloys[3], plates[3], calculation);
addElectronicsUpgrade("arcane_compute_gpu_256k", gpus[4], gpus[3], alloys[3], plates[3], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_256k", motherboards[4], motherboards[3], alloys[3], plates[3], logic);
recipes.addShaped("arcane_compute_heatsink_absolute", heatsinks[4], [
    [plates[3], heatExchangerBaffle, plates[3]],
    [thermoconductingTube, heatsinks[3], thermoconductingTube],
    [null, alloys[3], null]
]);
recipes.addShaped("arcane_compute_air_duct_absolute", ducts[4], [[aluminum, grille, aluminum], [plates[3], ducts[3], plates[3]], [aluminum, alloys[3], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_1024k", memory[5], memory[4], alloys[4], plates[4], calculation);
addElectronicsUpgrade("arcane_compute_gpu_1024k", gpus[5], gpus[4], alloys[4], plates[4], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_1024k", motherboards[5], motherboards[4], alloys[4], plates[4], logic);
recipes.addShaped("arcane_compute_heatsink_supreme", heatsinks[5], [
    [plates[4], cryotheumHeatSink, plates[4]],
    [thermoconductingTube, heatsinks[4], thermoconductingTube],
    [null, alloys[4], null]
]);
recipes.addShaped("arcane_compute_air_duct_supreme", ducts[5], [[aluminum, grille, aluminum], [plates[4], ducts[4], plates[4]], [aluminum, alloys[4], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_4096k", memory[6], memory[5], alloys[5], plates[5], calculation);
addElectronicsUpgrade("arcane_compute_gpu_4096k", gpus[6], gpus[5], alloys[5], plates[5], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_4096k", motherboards[6], motherboards[5], alloys[5], plates[5], logic);
recipes.addShaped("arcane_compute_heatsink_cosmic", heatsinks[6], [
    [plates[5], nitrogenHeatSink, plates[5]],
    [thermoconductingTube, heatsinks[5], thermoconductingTube],
    [null, alloys[5], null]
]);
recipes.addShaped("arcane_compute_air_duct_cosmic", ducts[6], [[aluminum, grille, aluminum], [plates[5], ducts[5], plates[5]], [aluminum, alloys[5], aluminum]]);

addElectronicsUpgrade("arcane_compute_memory_16384k", memory[7], memory[6], alloys[6], plates[6], calculation);
addElectronicsUpgrade("arcane_compute_gpu_16384k", gpus[7], gpus[6], alloys[6], plates[6], engineering);
addElectronicsUpgrade("arcane_compute_motherboard_16384k", motherboards[7], motherboards[6], alloys[6], plates[6], logic);
recipes.addShaped("arcane_compute_heatsink_infinite", heatsinks[7], [
    [plates[6], heliumHeatSink, plates[6]],
    [thermoconductingTube, heatsinks[6], thermoconductingTube],
    [heatExchangerBaffle, alloys[6], heatExchangerBaffle]
]);
recipes.addShaped("arcane_compute_air_duct_infinite", ducts[7], [[plates[6], grille, plates[6]], [plates[6], ducts[6], plates[6]], [aluminum, alloys[6], aluminum]]);
