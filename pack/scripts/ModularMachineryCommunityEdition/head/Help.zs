/*
recipes.addShapeless( ,[

]);
*/
// 星辉祭坛控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockaltar1_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockaltar:1>]);

// 天辉祭坛控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockaltar2_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockaltar:2>]);

// 五彩祭坛控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockaltar3_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockaltar:3>]);

// 共鸣祭坛控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockattunementaltar_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockattunementaltar>]);

// 仪式基座控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockritualpedestal_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockritualpedestal>]);

// 强效仪式基座
recipes.addShapeless(<modularmachinery:astralsorceryblockritualpedestal_controllerpro_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockritualpedestal>, <astralsorcery:blockcelestialcollectorcrystal>.reuse()]);

// 星能注入器控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockstarlightinfuser_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <astralsorcery:blockstarlightinfuser>]);

// 强效聚能水晶指引控制器
recipes.addShapeless(<modularmachinery:astralsorceryblockaltar4_controller> * 1, [<modularmachineryaddons:advancedmachineassembler>.reuse(), <modularmachinery:blockcasing:0>]);

//recraft
recipes.addShapeless("reastralsorceryblockaltar3", <astralsorcery:blockaltar:3> * 1, [
    <modularmachinery:astralsorceryblockaltar3_controller>
]);

recipes.addShapeless("reastralsorceryblockaltar1", <astralsorcery:blockaltar:1> * 1, [
    <modularmachinery:astralsorceryblockaltar1_controller>
]);

recipes.addShapeless("reastralsorceryblockaltar2", <astralsorcery:blockaltar:2> * 1, [
    <modularmachinery:astralsorceryblockaltar2_controller>
]);

recipes.addShapeless("reastralsorceryblockattunementaltar", <astralsorcery:blockattunementaltar> * 1, [
    <modularmachinery:astralsorceryblockattunementaltar_controller>
]);

recipes.addShapeless("reastralsorceryblockritualpedestal", <astralsorcery:blockritualpedestal> * 1, [
    <modularmachinery:astralsorceryblockritualpedestal_controller>
]);

recipes.addShapeless("reastralsorceryblockritualpedestalpro", <astralsorcery:blockritualpedestal>, [
    <modularmachinery:astralsorceryblockritualpedestal_controllerpro_controller>
]);

recipes.addShapeless("reastralsorceryblockstarlightinfuser", <astralsorcery:blockstarlightinfuser>, [
    <modularmachinery:astralsorceryblockstarlightinfuser_controller>
]);

//ie
recipes.addShapeless("modularmachinerydistillationtowerhelp_controller>", <modularmachinery:distillationtowerhelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IP:DistillationTower"}).reuse(),<immersiveengineering:metal_device1:6>
]);

recipes.addShapeless("modularmachineryrefineryhelp_controller", <modularmachinery:refineryhelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Refinery"}).reuse(),<immersiveengineering:metal_decoration0:5>
]);

recipes.addShapeless("modularmachineryexcavatorhelp_controller", <modularmachinery:excavatorhelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Excavator"}).reuse(),<immersiveengineering:metal_decoration0:5>
]);

recipes.addShapeless("modularmachinerycrudeblastfurnacehelp_controller", <modularmachinery:crudeblastfurnacehelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:BlastFurnace"}).reuse(),<immersiveengineering:stone_decoration:1>
]);

recipes.addShapeless("modularmachineryimprovedblastfurnacehelp_controller", <modularmachinery:improvedblastfurnacehelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:BlastFurnaceAdvanced"}).reuse(),<immersiveengineering:stone_decoration:2>
]);

recipes.addShapeless("modularmachineryarcfurnacehelp_controller", <modularmachinery:arcfurnacehelp_controller>,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:ArcFurnace"}).reuse(),<immersiveengineering:metal_decoration0:3>
]);

recipes.addShapeless(<modularmachinery:dieselgeneratorhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:DieselGenerator"}).reuse(),<immersiveengineering:metal_decoration0:7>
]);

recipes.addShapeless(<modularmachinery:industrialsqueezerhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Squeezer"}).reuse(),<immersiveengineering:metal_device1:6>
]);

recipes.addShapeless(<modularmachinery:industrialfermenterhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Fermenter"}).reuse(),<immersiveengineering:metal_device1:6>
]);

recipes.addShapeless(<modularmachinery:pumpjackhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IP:Pumpjack"}).reuse(),<immersiveengineering:metal_device1:6>
]);

recipes.addShapeless(<modularmachinery:mixerhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Mixer"}).reuse(),<immersiveengineering:metal_device1:6>
]);

recipes.addShapeless(<modularmachinery:alloykilnhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:AlloySmelter"}).reuse(),<immersiveengineering:stone_decoration:10>
]);

recipes.addShapeless(<modularmachinery:crusherhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:Crusher"}).reuse(),<immersiveengineering:metal_decoration0:4>
]);

recipes.addShapeless(<modularmachinery:cokeovenhelp_controller> ,[
<immersivepetroleum:schematic>.withTag({multiblock: "IE:CokeOven"}).reuse(),<immersiveengineering:stone_decoration>
]);