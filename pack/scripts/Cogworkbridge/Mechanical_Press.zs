import mods.cogworkbridge.Recipes;

// 动力冲压机：配方 ID、产物、输入。以下两种写法任选一种。
/*
Recipes.add(
    "pressing", "mystic_star/pressing/iron_sheet",
    <cogworkbridge:iron_sheet>,
    <ore:ingotIron>
);

Recipes.add(
    "pressing", "mystic_star/pressing/",
    ,
    
);

// 指定处理时间：输入、产物、概率、时间（tick）。仅支持一种必定产出的物品。
Recipes.addRecipe(
    "pressing", "mystic_star/pressing/iron_sheet",
    <ore:ingotIron>,
    [<cogworkbridge:iron_sheet>],
    [1.0], 100
);

// 如需替换原配方，将这一行放在新增配方之前。
Recipes.remove("pressing", <cogworkbridge:iron_sheet>);
*/
Recipes.add(
    "pressing", "mystic_star/pressing/plateSilver",
    <thermalfoundation:material:322>,
    <ore:ingotSilver>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateLead",
    <thermalfoundation:material:323>,
    <ore:ingotLead>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateAluminum",
    <thermalfoundation:material:324>,
    <ore:ingotAluminum>
);


Recipes.add(
    "pressing", "mystic_star/pressing/plateNickel",
    <thermalfoundation:material:325>,
    <ore:ingotNickel>
);


Recipes.add(
    "pressing", "mystic_star/pressing/platePlatinum",
    <thermalfoundation:material:326>,
    <ore:ingotPlatinum>
);


Recipes.add(
    "pressing", "mystic_star/pressing/plateIridium",
    <thermalfoundation:material:327>,
    <ore:ingotIridium>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateMithril",
    <thermalfoundation:material:328>,
    <ore:ingotMithril>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateSteel",
    <thermalfoundation:material:352>,
    <ore:ingotSteel>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateElectrum",
    <thermalfoundation:material:353>,
    <ore:ingotElectrum>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateInvar",
    <thermalfoundation:material:354>,
    <ore:ingotInvar>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateBronze",
    <thermalfoundation:material:355>,
    <ore:ingotBronze>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateConstantan",
    <thermalfoundation:material:356>,
    <ore:ingotConstantan>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateSignalum",
    <thermalfoundation:material:357>,
    <ore:ingotSignalum>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateLumium",
    <thermalfoundation:material:358>,
    <ore:ingotLumium>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateEnderium",
    <thermalfoundation:material:359>,
    <ore:ingotEnderium>
);

Recipes.add(
    "pressing", "mystic_star/pressing/plateLapis",
    <ic2:plate:4>,
    <ore:gemLapis>
);
