/*符文仪式
mods.mythicbotany.addRuneRitual(
    <minecraft:stone>,
    [<minecraft:stone:1>, mods.mythicbotany.entity("minecraft:zombie")],
    <minecraft:stone:1>,
    [1, 1, <botania:rune>,
     1, 0, <mythicbotany:helheim_rune>],
    5000,
    200
);
*/

mods.mythicbotany.addRuneRitual(
    <environmentaltech:void_ore_miner_cont_4>,
    [<astralsorcery:itemcraftingcomponent:4>, mods.mythicbotany.entity("farmers_future_delight:ravager")],
    <environmentaltech:void_ore_miner_cont_5>,
    [
    1, -1, <environmentaltech:litherite_crystal>,
    -1, 1, <environmentaltech:erodium_crystal>,
    2, -3, <environmentaltech:kyronite_crystal>,
    3, -2, <environmentaltech:pladium_crystal>,
    -2, -3, <environmentaltech:ionite_crystal>,
    -3, -2, <environmentaltech:aethium_crystal>,
    5, 5, <moretcon:gemvoidspar>,
    -5, -5, <thaumadditions:void_seed>,
    ],
    100000,
    2000
);