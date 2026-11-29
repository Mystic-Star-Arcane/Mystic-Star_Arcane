//gas256
recipes.addShaped(<nae2:material:9> * 1, [[<mekanism:otherdust:5>, <appliedenergistics2:material:23>, <mekanism:otherdust:5>], [<mekeng:gas_core_64k>, <appliedenergistics2:quartz_glass>, <mekeng:gas_core_64k>],[<mekanism:otherdust:5>, <mekeng:gas_core_64k>, <mekanism:otherdust:5>]]);
//gsa1024
recipes.addShaped(<nae2:material:10> * 1, [[<mekanism:otherdust:5>, <appliedenergistics2:material:23>, <mekanism:otherdust:5>], [<nae2:material:9>, <appliedenergistics2:quartz_glass>, <nae2:material:9>],[<mekanism:otherdust:5>, <nae2:material:9>, <mekanism:otherdust:5>]]);
//gsa4096
recipes.addShaped(<nae2:material:11> * 1, [[<mekanism:otherdust:5>, <appliedenergistics2:material:23>, <mekanism:otherdust:5>], [<nae2:material:10>, <appliedenergistics2:quartz_glass>, <nae2:material:10>],[<mekanism:otherdust:5>, <nae2:material:10>, <mekanism:otherdust:5>]]);
//gas16384
recipes.addShaped(<nae2:material:12> * 1, [[<mekanism:otherdust:5>, <appliedenergistics2:material:23>, <mekanism:otherdust:5>], [<nae2:material:11>, <appliedenergistics2:quartz_glass>, <nae2:material:11>],[<mekanism:otherdust:5>, <nae2:material:11>, <mekanism:otherdust:5>]]);

//gsa256
recipes.addShapeless(<nae2:storage_cell_gas_256k>,[<appliedenergistics2:material:39>,<nae2:material:9>]);
recipes.addShapeless(<nae2:storage_cell_gas_1024k>,[<appliedenergistics2:material:39>,<nae2:material:10>]);
recipes.addShapeless(<nae2:storage_cell_gas_4096k>,[<appliedenergistics2:material:39>,<nae2:material:11>]);
recipes.addShapeless(<nae2:storage_cell_gas_16384k>,[<appliedenergistics2:material:39>,<nae2:material:12>]);



//nae2gasstoragecellvoid
recipes.addShapeless(<nae2:gas_storage_cell_void>, [
    <appliedenergistics2:material:39>,<nae2:material>,<mekanism:gastank>.withTag({tier: 0})
]);
recipes.addShapeless(<nae2:storage_cell_void> * 1, [
    <appliedenergistics2:material:39>,<nae2:material>,<minecraft:chest>
]);

recipes.addShapeless(<nae2:fluid_storage_cell_void> * 1, [
    <appliedenergistics2:material:39>,<nae2:material>,<minecraft:glass_bottle>
]);