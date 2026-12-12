import crafttweaker.item.IIngredient;
import crafttweaker.item.IItemStack;

// ===================== 安全工具函数 =====================

function safeItemId(item as IItemStack) as string {
    if (isNull(item)) {
        return "invalid_item";
    }

    val cmd = item.commandString;
    val bare = cmd.substring(1, cmd.length - 1);

    var extra as string = "";
    if (item.damage != 0) {
        extra = extra + "_" + item.damage;
    }
    if (item.amount > 1) {
        extra = extra + "_x" + item.amount;
    }

    return bare + extra;
}

function ingrToString(ingr as IIngredient) as string {
    if (isNull(ingr)) {
        return "";
    }
    val cmd = ingr.commandString;
    if (cmd.startsWith("<") && cmd.endsWith(">")) {
        return cmd.substring(1, cmd.length - 1);
    }
    return cmd;
}

function toTokenArray(ingredients as IIngredient[]) as string[] {
    var tokens as string[] = [];
    for ingr in ingredients {
        tokens += ingrToString(ingr);
    }
    return tokens;
}

// ===================== 煎锅配方 =====================
function registerCampfireRecipe(inputs as IIngredient[], output as IItemStack, cookingTime as int) as void {
    if (isNull(inputs) || isNull(output) || output.amount <= 0) {
        print("营火配方注册失败：输入或输出无效");
        return;
    }

    var timeSuffix as string = "";
    if (cookingTime > 0) {
        timeSuffix = "_" + cookingTime;
    }

    val recipeName = "campfire_" + safeItemId(output) + timeSuffix;

    if (cookingTime <= 0) {
        mods.farmersdelight.Campfire.addRecipe(recipeName, inputs, output);
    } else {
        val inputTokens = toTokenArray(inputs);
        val outputId = output.definition.id;
        val outputCount = output.amount;
        mods.farmersdelight.Campfire.addRecipeAdvanced(recipeName, inputTokens, outputId, outputCount, cookingTime);
    }
}

// ===================== 厨锅配方 =====================
function registerCookingPotRecipe(inputs as IIngredient[], output as IItemStack, mode as int, containerStack as IItemStack) as void {
    if (isNull(inputs) || isNull(output) || output.amount <= 0) {
        print("厨锅配方注册失败：输入或输出无效");
        return;
    }

    val recipeName = "cookingpot_" + safeItemId(output);

    if (mode == 0) {
        mods.farmersdelight.CookingPot.addRecipe(recipeName, inputs, output);
    } else if (mode == 1) {
        if (!isNull(containerStack) && containerStack.amount > 0) {
            mods.farmersdelight.CookingPot.addRecipeWithContainer(recipeName, inputs, output, containerStack);
        } else {
            print("厨锅配方 '" + recipeName + "' 容器无效，降级为默认");
            mods.farmersdelight.CookingPot.addRecipe(recipeName, inputs, output);
        }
    } else if (mode == -1) {
        mods.farmersdelight.CookingPot.addRecipeWithoutContainer(recipeName, inputs, output);
    } else {
        print("厨锅配方注册失败：未知模式 " + mode);
    }
}

// ===================== 砧板配方 =====================
function registerCuttingBoardRecipe(inputs as IItemStack[], outputs as IItemStack[], mode as int, toolArray as IIngredient[], chances as float[]) as void {
    if (isNull(inputs) || inputs.length == 0 || isNull(outputs) || outputs.length == 0) {
        print("砧板配方注册失败：输入或输出为空");
        return;
    }

    var outputPart as string = "";
    var first as bool = true;
    for out in outputs {
        if (!isNull(out)) {
            if (first) {
                first = false;
            } else {
                outputPart = outputPart + "_";
            }
            outputPart = outputPart + safeItemId(out);
        }
    }
    val recipeName = "cuttingboard_" + outputPart;

    var ingredients as IIngredient[] = [];
    for stack in inputs {
        if (!isNull(stack)) {
            ingredients += stack as IIngredient;
        }
    }
    if (ingredients.length == 0) {
        return;
    }

    var effectiveChances as float[] = null;
    if (!isNull(chances) && chances.length == outputs.length) {
        effectiveChances = chances;
    }

    if (mode == 0) {
        mods.farmersdelight.CuttingBoard.addRecipeAdvanced(recipeName, ingredients, null, outputs, effectiveChances);
    } else if (mode == 1) {
        if (!isNull(toolArray) && toolArray.length > 0) {
            mods.farmersdelight.CuttingBoard.addRecipeAdvanced(recipeName, ingredients, toolArray, outputs, effectiveChances);
        } else {
            mods.farmersdelight.CuttingBoard.addRecipeAdvanced(recipeName, ingredients, null, outputs, effectiveChances);
        }
    } else if (mode == -1) {
        mods.farmersdelight.CuttingBoard.addRecipeAdvanced(recipeName, ingredients, [], outputs, effectiveChances);
    } else {
        print("砧板配方注册失败：未知模式 " + mode);
    }
}

// ============================================================
// 配方注册
// ============================================================

// --- 厨锅配方 ---
/*
registerCookingPotRecipe([输入], 输出, 模式, 容器);
registerCookingPotRecipe([], , , );
*/
// 模式：0 = 碗，1 = 指定容器，-1 = 无容器

registerCookingPotRecipe([<twilightforest:cooked_meef>, <minecraft:beetroot>, <farmersdelight:tomato>, <twilightforest:torchberries>], <twilightforest:meef_stroganoff>, 0, null);

// --- 砧板配方 ---
/*
registerCuttingBoardRecipe([输入],[输出],模式,[工具],[概率]);
registerCuttingBoardRecipe([],[], ,[],[]);
*/
// 模式：0 = 小刀，1 = 指定工具，-1 = 无工具
registerCuttingBoardRecipe([<thaumcraft:primordial_pearl>], [<thaumcraft:primordial_pearl:5> * 2], 1, [<thaumcraft:primal_crusher:*>], [0.9]);
registerCuttingBoardRecipe([<minecraft:cooked_beef>], [<thaumcraft:chunk> * 8], 0, null, null);
registerCuttingBoardRecipe([<minecraft:cooked_chicken>], [<thaumcraft:chunk:1> * 6], 0, null, null);
registerCuttingBoardRecipe([<minecraft:cooked_porkchop>], [<thaumcraft:chunk:2> * 8], 0, null, null);
registerCuttingBoardRecipe([<minecraft:cooked_fish>], [<thaumcraft:chunk:3> * 5], 0, null, null);
registerCuttingBoardRecipe([<minecraft:cooked_rabbit>], [<thaumcraft:chunk:4> * 5], 0, null, null);
registerCuttingBoardRecipe([<minecraft:cooked_mutton>], [<thaumcraft:chunk:5> * 6], 0, null, null);
registerCuttingBoardRecipe([<appliedenergistics2:quartz_glass>],[<contenttweaker:refined_bare_glass>,<contenttweaker:refined_bare_glass>],1,[<contenttweaker:precision_cutting_machine:*>],[1.0,0.1]);
registerCuttingBoardRecipe([<contenttweaker:refined_bare_glass>],[<contenttweaker:fiberglass>,<contenttweaker:fiberglass>],1,[<contenttweaker:precision_cutting_machine:*>],[1.0,0.1]);
registerCuttingBoardRecipe([<minecraft:cobblestone>],[<botania:manaresource:21>,<botania:manaresource:21>], 1,[<tconstruct:mattock>],[1.0,0.6]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*4], 1,[<minecraft:trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*5], 1,[<farmers_future_delight:bamboo_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*9], 1,[<farmers_future_delight:cherry_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*3], 1,[<farmers_future_delight:crimson_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*3], 1,[<farmers_future_delight:warped_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*3], 1,[<twilightforest:sort_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<tconstruct:soil>],[<contenttweaker:unshaped_seared_brick>*8], 1,[<twilightforest:time_trapdoor>],[1.0]);
registerCuttingBoardRecipe([<minecraft:chest>],[<appliedenergistics2:material:40>,<thermalfoundation:material:800>*4], 0,null,null);
registerCuttingBoardRecipe([<ic2:rubber_wood>],[<minecraft:planks:4> * 4,<ic2:misc_resource:4>], 0,null,null);
