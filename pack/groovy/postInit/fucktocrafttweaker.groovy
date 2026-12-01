// 删除
mods.mekanism.enrichment_chamber.removeByInput(item('minecraft:quartz_ore'))
furnace.removeByOutput(item('appliedenergistics2:material:5'))
mods.thermalexpansion.furnace.removeByOutput(item('appliedenergistics2:material:5'))
//星辉转换
mods.astralsorcery.light_transmutation.recipeBuilder()
    .input(blockstate('cavesnotcliffs:pumpkin'))
    .output(blockstate('minecraft:cake'))
    .cost(150)
    .register()

//无尽压缩机
mods.avaritia.compressor.add(item('avaritia:singularity:13'), item('thermalfoundation:storage:6'), 8200)
mods.avaritia.compressor.add(item('avaritia:singularity:14'), item('thermalfoundation:storage:7'), 8200)
// 燃烧
inWorldCrafting.burning.recipeBuilder()
    .input(ore('logWood'))
    .output(item('minecraft:coal:1'))
    .ticks(600)
    .register()
inWorldCrafting.burning.recipeBuilder()
    .input(item('minecraft:redstone'))
    .output(item('fluxnetworks:flux'))
    .ticks(1)
    .register()

// 流体+物品=流体
inWorldCrafting.fluidToFluid.recipeBuilder()
    .fluidInput(fluid('water'))
    .input(item('astralsorcery:itemcraftingcomponent:4'))
    .fluidOutput(fluid('astralsorcery.liquidstarlight'))
    .register()
inWorldCrafting.fluidToFluid.recipeBuilder()
    .fluidInput(fluid('astralsorcery.liquidstarlight'))
    .input(item('contenttweaker:orichalcos_nugget') * 30)
    .fluidOutput(fluid('shimmer'))
    .register()
//物品+流体转物品
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('pyrotheum'))
            .input(item('deepmoblearning:data_model_blank'))
            .output(item('deepmoblearning:data_model_blaze'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('blueslime'))
            .input(item('deepmoblearning:data_model_blank'))
            .output(item('deepmoblearning:data_model_tinker_slime'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('ender'))
            .input(item('deepmoblearning:data_model_blank'))
            .output(item('deepmoblearning:data_model_enderman'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('fluidedmana'))
            .input(item('botania:manaresource:14'))
            .output(item('deepmoblearning:data_model_guardianofgaia'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('purifying_fluid'))
            .input(item('thaumcraft:taint_soil'))
            .output(item('minecraft:dirt'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('purifying_fluid'))
            .input(item('thaumcraft:taint_rock'))
            .output(item('thaumcraft:stone_porous'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('sulfuric_acid'))
            .input(item('deepmoblearning:data_model_blank'))
            .output(item('deepmoblearning:data_model_creeper'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('water'))
            .input(item('minecraft:quartz'))
            .input(item('appliedenergistics2:material'))
            .input(item('minecraft:packed_ice'))
            .output(item('ae2_meteorite_addon:liquid_quartz'))
            .register()
    inWorldCrafting.fluidToItem.recipeBuilder()
            .fluidInput(fluid('ic2coolant'))
            .input(item('ae2_meteorite_addon:liquid_quartz'))
            .output(item('ae2_meteorite_addon:liquid_quartz_charged'))
            .register()

def rockCrystalOutput = item('astralsorcery:itemrockcrystalsimple')
def rockCrystalNBT = new NBTTagCompound()
def rockAstroTag = new NBTTagCompound()
def rockCrystalProps = new NBTTagCompound()

rockCrystalProps.setInteger('collectiveCapability', 100)
rockCrystalProps.setInteger('size', 400)
rockCrystalProps.setInteger('fract', 0)
rockCrystalProps.setInteger('purity', 100)
rockCrystalProps.setInteger('sizeOverride', -1)

rockAstroTag.setTag('crystalProperties', rockCrystalProps)
rockCrystalNBT.setTag('astralsorcery', rockAstroTag)
rockCrystalOutput.setTagCompound(rockCrystalNBT)

inWorldCrafting.fluidToItem.recipeBuilder()
    .fluidInput(fluid('crystalgrowingsolution')) 
    .input(item('astralsorcery:itemrockcrystalsimple'))
    .output(rockCrystalOutput)
    .register()

def celestialCrystalOutput = item('astralsorcery:itemcelestialcrystal')
def celestialCrystalNBT = new NBTTagCompound()
def celestialAstroTag = new NBTTagCompound()
def celestialCrystalProps = new NBTTagCompound()

celestialCrystalProps.setInteger('collectiveCapability', 100)
celestialCrystalProps.setInteger('size', 900)
celestialCrystalProps.setInteger('fract', 0)
celestialCrystalProps.setInteger('purity', 100)
celestialCrystalProps.setInteger('sizeOverride', -1)

celestialAstroTag.setTag('crystalProperties', celestialCrystalProps)
celestialCrystalNBT.setTag('astralsorcery', celestialAstroTag)
celestialCrystalOutput.setTagCompound(celestialCrystalNBT)

inWorldCrafting.fluidToItem.recipeBuilder()
    .fluidInput(fluid('crystalgrowingsolution'))
    .input(item('astralsorcery:itemcelestialcrystal'))
    .output(celestialCrystalOutput)
    .register()
//活塞压制合成
    inWorldCrafting.pistonPush.recipeBuilder()
        .input(item('tconstruct:ingots:4') * 3)
        .output(item('deepmoblearning:data_model_animals'))
        .register()
//富集仓
mods.mekanism.enrichment_chamber.add(item('minecraft:quartz_ore'), item('minecraft:quartz') * 2)

//熔炉
furnace.add(ore('dustNetherQuartz'), item('nuclearcraft:gem:6'))
furnace.add(item('appliedenergistics2:material:2'), item('nuclearcraft:gem:6'))
//红石炉
mods.thermalexpansion.furnace.add(2000, ore('dustNetherQuartz'), item('nuclearcraft:gem:6'))
mods.thermalexpansion.furnace.add(2000, item('appliedenergistics2:material:2'), item('nuclearcraft:gem:6'))

// 无尽之锭
mods.avaritia.extreme_crafting.addShaped(item('avaritia:resource', 6), [
    [null, null, null, null, null, null, null, null, null],
    [item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('avaritia:resource', 5), item('avaritia:resource', 5), item('contenttweaker:quasar'), item('mekanism:antimatterpellet'), item('contenttweaker:quasar'), item('avaritia:resource', 5), item('avaritia:resource', 5), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('avaritia:resource', 5), item('mekanism:cosmicmatter'), item('avaritia:cosmic_meatballs'), item('avaritia:ultimate_stew'), item('avaritia:endest_pearl'), item('mekanism:cosmicmatter'), item('avaritia:resource', 5), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('mekanism:antimatterpellet'), item('super_solar_panels:crafting', 9), item('mekanism_extras:alloy_spectrum'), item('mekanism_extras:alloy_spectrum'), item('mekanism_extras:alloy_spectrum'), item('super_solar_panels:crafting', 9), item('mekanism:antimatterpellet'), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('avaritia:resource', 5), item('mekanism:cosmicmatter'), item('avaritia:endest_pearl'), item('avaritia:ultimate_stew'), item('avaritia:cosmic_meatballs'), item('mekanism:cosmicmatter'), item('avaritia:resource', 5), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('avaritia:resource', 5), item('avaritia:resource', 5), item('contenttweaker:quasar'), item('mekanism:antimatterpellet'), item('contenttweaker:quasar'), item('avaritia:resource', 5), item('avaritia:resource', 5), item('avaritia:resource', 4)],
    [item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4), item('avaritia:resource', 4)],
    [null, null, null, null, null, null, null, null, null]
])

// 寰宇肉丸
mods.avaritia.extreme_crafting.addShaped(item('avaritia:cosmic_meatballs') * 2, [
    [item('minecraft:cooked_porkchop'), item('minecraft:cooked_beef'), item('minecraft:cooked_chicken'), item('minecraft:cooked_mutton'), item('minecraft:cooked_rabbit'), item('minecraft:rotten_flesh'), item('thaumcraft:triple_meat_treat'), item('tconstruct:edible', 10), item('tconstruct:edible', 11)],
    [item('tconstruct:edible', 12), item('tconstruct:edible', 14), item('tconstruct:edible', 15), item('contenttweaker:orichalcos_nugget'), null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null]
])

// 超级煲
mods.avaritia.extreme_crafting.addShaped(item('avaritia:ultimate_stew') * 2, [
    [item('minecraft:wheat'), item('minecraft:carrot'), item('minecraft:beetroot'), item('minecraft:potato'), item('minecraft:apple'), item('minecraft:melon_block'), item('minecraft:pumpkin'), item('minecraft:brown_mushroom'), item('minecraft:red_mushroom')],
    [item('minecraft:cactus'), item('minecraft:chorus_fruit'), item('botania:manacookie'), item('tconstruct:ingots', 4), null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, null, null, null, null, null]
])

// 终望珍珠
mods.avaritia.extreme_crafting.addShaped(item('avaritia:endest_pearl') * 2, [
    [null, null, null, item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), null, null, null],
    [null, item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), null],
    [null, item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('mekanism:antimatterpellet'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal'), null],
    [item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal')],
    [item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('mekanism:antimatterpellet'), item('minecraft:ender_pearl'), item('more_avaritia:coal_singularity'), item('minecraft:ender_pearl'), item('mekanism:antimatterpellet'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal')],
    [item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal')],
    [null, item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('mekanism:antimatterpellet'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal'), null],
    [null, item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('minecraft:ender_pearl'), item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), null],
    [null, null, null, item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), item('environmentaltech:lonsdaleite_crystal'), null, null, null]
])

// 无尽催化剂
mods.avaritia.extreme_crafting.addShaped(item('avaritia:resource', 5), [
    [null, null, null, null, null, null, null, null, null],
    [null, null, null, null, item('nae2:material', 4), null, null, null, null],
    [null, null, item('avaritia:singularity'), item('avaritia:singularity', 1), item('avaritia:singularity', 2), item('avaritia:singularity', 3), item('avaritia:singularity', 4), null, null],
    [null, null, item('avaritia:singularity', 5), item('astralsorcery:itemcraftingcomponent', 1), item('threng:material', 5), item('thaumictinkerer:kamiresource', 3), item('avaritia:singularity', 6), null, null],
    [null, item('nae2:material', 8), item('avaritia:singularity', 7), item('thermalfoundation:material', 167), item('mekanism_extras:alloy_spectrum'), item('mekanism:ingot'), item('avaritia:singularity', 8), item('thermalfoundation:upgrade', 35), null],
    [null, null, item('avaritia:singularity', 9), item('extrabotany:material', 1), item('ebwizardry:grand_crystal'), item('deepmoblearning:glitch_infused_ingot'), item('avaritia:singularity', 10), null, null],
    [null, null, item('avaritia:singularity', 11), item('avaritia:singularity', 12), item('avaritia:singularity', 13), item('avaritia:singularity', 14), item('more_avaritia:coal_singularity'), null, null],
    [null, null, null, null, item('nae2:material', 12), null, null, null, null],
    [null, null, null, null, null, null, null, null, null]
])