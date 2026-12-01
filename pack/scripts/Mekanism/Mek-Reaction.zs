/*加压反应室
mods.mekanism.reaction.addRecipe(IIngredient itemInput, ILiquidStack liquidInput, IGasStack gasInput, IItemStack itemOutput, IGasStack gasOutput, double energy, int duration);
mods.mekanism.reaction.addRecipe(<mekanism:polyethene>, <liquid:liquidethene>, <gas:oxygen>, <mekanism:polyethene> * 8, <gas:oxygen>, 50000, 2000);
mods.mekanism.reaction.addRecipe(,,,,,,);
*/
mods.mekanism.reaction.addRecipe(<contenttweaker:cf_powder_fix_sand>,<liquid:water> * 100,<gas:oxygen> * 100,<ic2:resource:11>,<gas:chlorine> * 10,50000,2000);
mods.mekanism.reaction.addRecipe(<thaumicwonders:primordial_grain>, <liquid:cryotheum> * 1000, <gas:gas_primordial_grain> * 1000, <thaumicwonders:primordial_grain> * 2, <gas:spentnuclearwaste> * 100,100000 ,2000);
mods.mekanism.reaction.addRecipe(<contenttweaker:empty_defense_radiation_canister>,<liquid:water> * 10000,<gas:fissilefuel> * 10000,<contenttweaker:canned_fissile_fuel>,<gas:hydrogen> * 10000,50000,2000);