
/*
mods.mekanism.nucleosynthesizer.addRecipe(, , , , );
mods.mekanism.nucleosynthesizer.addRecipe(输入, 气体, 输出, 能量, 时间);
*/

//无限D-T
mods.mekanism.nucleosynthesizer.addRecipe(<extendedae:infinity_cell>.withTag({r: {FluidName: "water", Count: 0 as byte, Cnt: 1 as long, Req: 0 as long, Craft: 0 as byte}, t: "f"}), <gas:antimatter> * 1000, <extendedae:infinity_cell>.withTag({r: {FluidName: "liquidfusionfuel", Count: 0 as byte, Cnt: 1 as long, Req: 0 as long, Craft: 0 as byte}, t: "f"}), 2000000, 1000);

//无限核废水
mods.mekanism.nucleosynthesizer.addRecipe(<extendedae:infinity_cell>.withTag({r: {FluidName: "liquidfusionfuel", Count: 0 as byte, Cnt: 1 as long, Req: 0 as long, Craft: 0 as byte}, t: "f"}), <gas:nuclearwaste> * 90000,<extendedae:infinity_cell>.withTag({r: {FluidName: "nuclearwaste", Count: 0 as byte, Cnt: 1 as long, Req: 0 as long, Craft: 0 as byte}, t: "f"}), 2000000, 1000);