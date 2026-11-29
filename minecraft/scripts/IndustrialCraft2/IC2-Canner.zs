import mods.ic2.Canner;

/*流体/固体装罐机
装罐模式
mods.ic2.Canner.addBottleRecipe(IItemStack output, IIngredient container, IIngredient filler);
mods.ic2.Canner.addBottleRecipe(, , );

混合模式
mods.ic2.Canner.addEnrichRecipe(ILiquidStack output, ILiquidStack input, IIngredient additive);
mods.ic2.Canner.addEnrichRecipe(, , );
*/

mods.ic2.Canner.addEnrichRecipe(<liquid:crystalgrowingsolution> * 100, <liquid:astralsorcery.liquidstarlight> * 1, <astralsorcery:itemcraftingcomponent:2>);
mods.ic2.Canner.addEnrichRecipe(<liquid:flux_goo> * 1000, <liquid:fluidedmana> * 500,<thaumcraft:crystal_vitium> );