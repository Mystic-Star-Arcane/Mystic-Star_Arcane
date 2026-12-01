#loader crafttweaker reloadable

import crafttweaker.data.IData;

// 0 → 1
recipes.addShaped("tfunit_upgrade_a", <tfstorage:tfunit:1>, [
    [<minecraft:ender_pearl>, <appliedenergistics2:quartz_glass>, <minecraft:ender_pearl>],
    [<appliedenergistics2:part:16>, <tfstorage:tfunit:0>.marked("p"), <appliedenergistics2:part:16>],
    [<contenttweaker:refined_bare_glass>, <appliedenergistics2:material:36>, <contenttweaker:refined_bare_glass>]], 
    function(out, ins, info) {
        var data as IData = ins.p.tag;
    return out.withTag(data);
    },
null);

// 1 → 2
recipes.addShaped("tfunit_upgrade_b", <tfstorage:tfunit:2>, [
    [<minecraft:ender_pearl>, <appliedenergistics2:quartz_glass>, <minecraft:ender_pearl>],
    [<appliedenergistics2:part:16>, <tfstorage:tfunit:1>.marked("p"), <appliedenergistics2:part:16>],
    [<contenttweaker:refined_bare_glass>, <appliedenergistics2:material:37>, <contenttweaker:refined_bare_glass>]], 
    function(out, ins, info) {
        var data as IData = ins.p.tag;
    return out.withTag(data);
    },
null);

// 2 → 3
recipes.addShaped("tfunit_upgrade_c", <tfstorage:tfunit:3>, [
    [<minecraft:ender_pearl>, <appliedenergistics2:quartz_glass>, <minecraft:ender_pearl>],
    [<appliedenergistics2:part:16>, <tfstorage:tfunit:2>.marked("p"), <appliedenergistics2:part:16>],
    [<contenttweaker:refined_bare_glass>, <appliedenergistics2:material:38>, <contenttweaker:refined_bare_glass>]], 
    function(out, ins, info) {
        var data as IData = ins.p.tag;
    return out.withTag(data);
    },
null);

//包-大包
recipes.addShaped("tfstorage_tfbag", <tfstorage:tfbag:1>, [
    [<modularrouters:blank_upgrade>, <modularrouters:blank_module>, <modularrouters:blank_upgrade>],
    [<appliedenergistics2:dense_energy_cell>, <tfstorage:tfbag>.marked("p"), <appliedenergistics2:dense_energy_cell>],
    [<modularrouters:blank_upgrade>, <appliedenergistics2:drive>, <modularrouters:blank_upgrade>]], 
    function(out, ins, info) {
        var data as IData = ins.p.tag;
    return out.withTag(data);
    },
null);