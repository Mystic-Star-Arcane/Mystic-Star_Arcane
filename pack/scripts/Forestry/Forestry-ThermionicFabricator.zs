import mods.forestry.ThermionicFabricator;

/*
mods.forestry.ThermionicFabricator.addCast(IItemStack output, IIngredient[][] ingredients, ILiquidStack liquidStack, @Optional IItemStack plan);
mods.forestry.ThermionicFabricator.addCast(, [[,,],[,,],[,,]], );
*/

//养蜂人
mods.forestry.ThermionicFabricator.addCast(<contenttweaker:bee_keeper>, 
    [[<forestry:bee_combs>,<forestry:bee_combs:2>,<forestry:bee_combs:3>],
    [<forestry:bee_combs:4>,<botania:terrasword>,<forestry:bee_combs:5>],
    [<forestry:bee_combs:6>,<forestry:bee_combs:7>,<forestry:bee_combs:15>]]
    , <liquid: glass> * 144, <forestry:honey_drop>);