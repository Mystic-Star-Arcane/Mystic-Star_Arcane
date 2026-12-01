#loader crafttweaker reloadable

import native.net.minecraft.item.ItemStack;
import native.net.minecraft.block.state.IBlockState;
import native.vazkii.botania.api.BotaniaAPI;
 
import crafttweaker.item.IItemStack;
 
 
zenClass ManaInfusionR{
    zenConstructor(input as IItemStack, mana as int, output as IItemStack, catalyst as IItemStack){
        val o=output as ItemStack;
        val i=input as ItemStack;
        val c=catalyst.asBlock().definition.getStateFromMeta(catalyst.damage) as IBlockState;
        val r=BotaniaAPI.registerManaInfusionRecipe(o, i, mana);
        r.setCatalyst(c);
    }
}

// ManaInfusionR(输入, 魔力, 输出, 催化剂);
// ManaInfusionR(,,,);
ManaInfusionR(<botaniverse:morerune>, 1000000, <contenttweaker:nilfheimupgrade>, <contenttweaker:imprint_catalyst>);
ManaInfusionR(<botaniverse:morerune:1>, 1000000, <contenttweaker:muspelheimupgrade>, <contenttweaker:imprint_catalyst>);
ManaInfusionR(<botaniverse:morerune:2>, 1000000, <contenttweaker:alfheimupgrade>, <contenttweaker:imprint_catalyst>);
ManaInfusionR(<botaniverse:morerune:3>, 1000000, <contenttweaker:asgardupgrade>, <contenttweaker:imprint_catalyst>);
ManaInfusionR(<ae2_meteorite_addon:mana_quartz>, 10000, <ae2_meteorite_addon:mana_quartz_charged>,<contenttweaker:mana_quartz_block>);
ManaInfusionR(<contenttweaker:mana_quartz_block>, 40000, <ae2_meteorite_addon:mana_quartz_charged> * 4,<contenttweaker:mana_quartz_block>);