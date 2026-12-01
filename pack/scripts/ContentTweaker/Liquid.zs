#loader contenttweaker
#priority 2
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.game.IGame;
import mods.contenttweaker.Fluid;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Color;


//液态电
val plasma = mods.contenttweaker.VanillaFactory.createFluid("plasma_", Color.fromHex("6fff6c").getIntColor());
plasma.material = <blockmaterial:lava>;
plasma.viscosity = 10;
plasma.density = 6500;
plasma.colorize = true;
plasma.temperature = 10000;
plasma.luminosity = 13;
plasma.color = Color.fromHex("6fff6c").getIntColor();
plasma.stillLocation = "base:fluids/molten";
plasma.flowingLocation = "base:fluids/molten_flowing";
plasma.register();

//微光
val shimmer = mods.contenttweaker.VanillaFactory.createFluid("shimmer", Color.fromHex("000000").getIntColor());
shimmer.viscosity = 100;
shimmer.density = 1;
shimmer.colorize = true;
shimmer.temperature = 0;
shimmer.luminosity = 7;
shimmer.color = Color.fromHex("ef7cec").getIntColor();
shimmer.stillLocation = "contenttweaker:fluids/shimmer";
shimmer.flowingLocation = "contenttweaker:fluids/shimmer";
shimmer.register();

//水晶生长液
val CrystalGrowingSolution = mods.contenttweaker.VanillaFactory.createFluid("CrystalGrowingSolution", Color.fromHex("000000").getIntColor());
CrystalGrowingSolution.viscosity = 100;
CrystalGrowingSolution.density = 1;
CrystalGrowingSolution.colorize = true;
CrystalGrowingSolution.temperature = 0;
CrystalGrowingSolution.luminosity = 7;
CrystalGrowingSolution.color = Color.fromHex("ef7cec").getIntColor();
CrystalGrowingSolution.stillLocation = "contenttweaker:fluids/CrystalGrowingSolution";
CrystalGrowingSolution.flowingLocation = "contenttweaker:fluids/CrystalGrowingSolution";
CrystalGrowingSolution.register();

//匠魂
val gemigniglomerate = mods.contenttweaker.VanillaFactory.createFluid("gemigniglomerate", Color.fromHex("000000").getIntColor());
gemigniglomerate.viscosity = 100;
gemigniglomerate.density = 1;
gemigniglomerate.colorize = true;
gemigniglomerate.temperature = 0;
gemigniglomerate.luminosity = 7;
gemigniglomerate.color = Color.fromHex("ef7cec").getIntColor();
gemigniglomerate.stillLocation = "contenttweaker:fluids/gemigniglomerate";
gemigniglomerate.flowingLocation = "contenttweaker:fluids/gemigniglomerate";
gemigniglomerate.register();

val gemenderal = mods.contenttweaker.VanillaFactory.createFluid("gemenderal", Color.fromHex("000000").getIntColor());
gemenderal.viscosity = 100;
gemenderal.density = 1;
gemenderal.colorize = true;
gemenderal.temperature = 0;
gemenderal.luminosity = 7;
gemenderal.color = Color.fromHex("ef7cec").getIntColor();
gemenderal.stillLocation = "contenttweaker:fluids/gemenderal";
gemenderal.flowingLocation = "contenttweaker:fluids/gemenderal";
gemenderal.register();

val gemerythynite = mods.contenttweaker.VanillaFactory.createFluid("gemerythynite", Color.fromHex("000000").getIntColor());
gemerythynite.viscosity = 100;
gemerythynite.density = 1;
gemerythynite.colorize = true;
gemerythynite.temperature = 0;
gemerythynite.luminosity = 7;
gemerythynite.color = Color.fromHex("ef7cec").getIntColor();
gemerythynite.stillLocation = "contenttweaker:fluids/gemerythynite";
gemerythynite.flowingLocation = "contenttweaker:fluids/gemerythynite";
gemerythynite.register();

val radiant_steam = mods.contenttweaker.VanillaFactory.createFluid("radiant_steam", Color.fromHex("000000").getIntColor());
radiant_steam.viscosity = 100;
radiant_steam.density = 1;
radiant_steam.colorize = true;
radiant_steam.temperature = 0;
radiant_steam.luminosity = 7;
radiant_steam.color = Color.fromHex("ef7cec").getIntColor();
radiant_steam.stillLocation = "mekanism:blocks/liquid/liquidstone";
radiant_steam.flowingLocation = "mekanism:blocks/liquid/liquidstone";
radiant_steam.register();

val bullion_lead = mods.contenttweaker.VanillaFactory.createFluid("bullion_lead", Color.fromHex("000000").getIntColor());
bullion_lead.viscosity = 100;
bullion_lead.density = 1;
bullion_lead.colorize = true;
bullion_lead.temperature = 0;
bullion_lead.luminosity = 7;
bullion_lead.color = Color.fromHex("837559").getIntColor();
bullion_lead.stillLocation = "contenttweaker:fluids/bullion_lead";
bullion_lead.flowingLocation = "contenttweaker:fluids/bullion_lead";
bullion_lead.register();

//故障奇点液
val fault_singularity_liquid = mods.contenttweaker.VanillaFactory.createFluid("fault_singularity_liquid", Color.fromHex("614eab").getIntColor());
fault_singularity_liquid.material = <blockmaterial:lava>;
fault_singularity_liquid.viscosity = 100;
fault_singularity_liquid.density = 1;
fault_singularity_liquid.colorize = true;
fault_singularity_liquid.temperature = 0;
fault_singularity_liquid.luminosity = 6;
fault_singularity_liquid.color = Color.fromHex("614eab").getIntColor();
fault_singularity_liquid.stillLocation = "base:fluids/molten";
fault_singularity_liquid.flowingLocation = "base:fluids/molten_flowing";
fault_singularity_liquid.register();