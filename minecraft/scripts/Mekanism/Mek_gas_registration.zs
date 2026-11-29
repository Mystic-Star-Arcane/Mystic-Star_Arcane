#loader mekanism

mods.mekanism.infuse.registerType("NETHERSTAR", "mekanism:blocks/infuse/NETHERSTAR", "infuse.NETHERSTAR");
mods.mekanism.infuse.registerType("NETHERITE", "mekanism:blocks/infuse/NETHERITE", "infuse.NETHERITE");
mods.mekanism.infuse.registerType("NEUTRON", "mekanism:blocks/infuse/NEUTRON", "infuse.NEUTRON");

val gasBuilder1 = mods.mekanism.gas.create("gas_primordial_grain");
gasBuilder1.tint(0x7B1160);
gasBuilder1.translationKey("gas.gas_primordial_grain");
val Gas_Primordial_Grain = gasBuilder1.register();

val gasBuilder2 = mods.mekanism.gas.create("silicon");
gasBuilder2.tint(0x474449);
gasBuilder2.translationKey("gas.silicon");
val Silicon = gasBuilder2.register();

val gasBuilder3 = mods.mekanism.gas.create("mineral_rich_molten_silicon_gas");
gasBuilder3.tint(0x381803);
gasBuilder3.translationKey("gas.mineral_rich_molten_silicon_gas");
val MineralRichMoltenSiliconGas = gasBuilder3.register();

val gasBuilder4 = mods.mekanism.gas.create("gaseous_magma");
gasBuilder4.tint(0xedb94e);
gasBuilder4.translationKey("gas.gaseous_magma");
val gaseousMagma = gasBuilder4.register();


mods.mekanism.gas.setFluid("silicon", "silicon");
mods.mekanism.gas.setFluid("gaseous_magma", "lava");