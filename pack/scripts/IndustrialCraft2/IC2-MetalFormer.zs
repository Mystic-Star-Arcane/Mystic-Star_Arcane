import mods.ic2.MetalFormer;

/*金属成型机
    挤压-线
mods.ic2.MetalFormer.addExtrudingRecipe(IItemStack output, IIngredient input);
mods.ic2.MetalFormer.addExtrudingRecipe(, );
    辊压-锤
mods.ic2.MetalFormer.addRollingRecipe(IItemStack output, IIngredient input);
mods.ic2.MetalFormer.addRollingRecipe(, );
    切割-剪刀
mods.ic2.MetalFormer.addCuttingRecipe(IItemStack output, IIngredient input);
mods.ic2.MetalFormer.addCuttingRecipe(, );
*/

mods.ic2.MetalFormer.addExtrudingRecipe(<cogwork_bridge_crafts_additions:electrum_wire> * 2, <ore:ingotElectrum>);
mods.ic2.MetalFormer.addExtrudingRecipe(<immersiveengineering:material:23> * 2, <ore:ingotSteel>);
mods.ic2.MetalFormer.addExtrudingRecipe(<immersiveengineering:material:22> * 2, <thermalfoundation:material:132>);
mods.ic2.MetalFormer.addExtrudingRecipe(<cogwork_bridge_crafts_additions:copper_wire> * 2, <thermalfoundation:material:320>);
mods.ic2.MetalFormer.addExtrudingRecipe(<cogwork_bridge_crafts_additions:iron_wire> * 2, <ore:ingotIron>);
mods.ic2.MetalFormer.addExtrudingRecipe(<cogwork_bridge_crafts_additions:gold_wire> * 2, <ore:ingotGold>);

mods.ic2.MetalFormer.addRollingRecipe(<ic2:plate:4>, <minecraft:dye:4>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:322>, <thermalfoundation:material:130>);    
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:324>, <thermalfoundation:material:132>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:325>, <thermalfoundation:material:133>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:326>, <thermalfoundation:material:134>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:327>, <thermalfoundation:material:135>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:328>, <thermalfoundation:material:136>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:353>, <ore:ingotElectrum>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:354>, <thermalfoundation:material:162>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:356>, <thermalfoundation:material:164>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:357>, <thermalfoundation:material:165>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:358>, <thermalfoundation:material:166>);
mods.ic2.MetalFormer.addRollingRecipe(<thermalfoundation:material:359>, <thermalfoundation:material:167>);
mods.ic2.MetalFormer.addRollingRecipe(<thaumcraft:plate>, <thaumcraft:ingot:2>);
mods.ic2.MetalFormer.addRollingRecipe(<redstonearsenal:material:128>, <redstonearsenal:material:32>);

mods.ic2.MetalFormer.addCuttingRecipe(<cogwork_bridge_crafts_additions:electrum_wire>* 2, <ore:plateElectrumFlux>);
mods.ic2.MetalFormer.addCuttingRecipe(<immersiveengineering:material:23> * 2, <thermalfoundation:material:352>);
mods.ic2.MetalFormer.addCuttingRecipe(<immersiveengineering:material:22>* 2, <thermalfoundation:material:324>);
mods.ic2.MetalFormer.addCuttingRecipe(<cogwork_bridge_crafts_additions:copper_wire>* 2, <ore:plateCopper>);
mods.ic2.MetalFormer.addCuttingRecipe(<cogwork_bridge_crafts_additions:iron_wire>* 2, <ore:plateIron>);
mods.ic2.MetalFormer.addCuttingRecipe(<cogwork_bridge_crafts_additions:gold_wire>* 2, <ore:plateGold>);