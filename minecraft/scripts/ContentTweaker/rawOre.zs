#loader contenttweaker
import mods.contenttweaker.MaterialSystem;
import mods.contenttweaker.Part;
 
function rawregister(name as string , Color as string) {
    val rawMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("raw").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("raw").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(rawMaterialPart);
}

function clumpregister(name as string , Color as string) {
    val clumpMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("clump").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("clump").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(clumpMaterialPart);
}

function shardregister(name as string , Color as string) {
    val shardMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("shard").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("shard").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(shardMaterialPart);
}

function nuggetregister(name as string , Color as string) {
    val nuggetMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("nugget").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("nugget").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(nuggetMaterialPart);
}

function crushedregister(name as string , Color as string) {
    val crushedMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("crushed").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("crushed").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(crushedMaterialPart);
}

function dirtyregister(name as string , Color as string) {
    val dirtyMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("dirty").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("dirty").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(dirtyMaterialPart);
}

function dustregister(name as string , Color as string) {
    val dustMaterialPart as Part[] = [MaterialSystem.getPartBuilder().setName("dust").setPartType(MaterialSystem.getPartType("item")).setHasOverlay(false).setOreDictName("dust").build()];
 
    MaterialSystem.getMaterialBuilder().setName(name).setColor(Color).build().registerParts(dustMaterialPart);
}
//clumpregister("" , 0x);碎块
clumpregister("Cinnabar" , 0x740c0c);         // 朱砂
clumpregister("Nickel" , 0xe8dd9c);           // 镍
clumpregister("Aluminum" , 0x7b5848);         // 铝
clumpregister("AstralStarmetal" , 0x0050b5);  // 星辉
clumpregister("Thorium" , 0x2c2c2c);          // 钍
clumpregister("Boron" , 0x5f5f5f);            // 硼
clumpregister("Lithium" , 0xcdcdcd);          // 锂
clumpregister("Magnesium" , 0xecd0ea);        // 镁
clumpregister("Iridium", 0xdddce4);           // 铱
clumpregister("Mithril", 0x63d7ff);           // 秘银
clumpregister("Zracohlium", 0x2d311e);        // 辐金
clumpregister("Gravitonium", 0x092b06);       // 重力鎓
clumpregister("Irradium", 0x30ea00);          // 镭

//shardregister("" , 0x);碎片
shardregister("Cinnabar" , 0x740c0c);         // 朱砂
shardregister("Nickel" , 0xe8dd9c);           // 镍
shardregister("Aluminum" , 0x7b5848);         // 铝
shardregister("AstralStarmetal" , 0x0050b5);  // 星辉
shardregister("Thorium" , 0x2c2c2c);          // 钍
shardregister("Boron" , 0x5f5f5f);            // 硼
shardregister("Lithium" , 0xcdcdcd);          // 锂
shardregister("Magnesium" , 0xecd0ea);        // 镁
shardregister("Iridium", 0xdddce4);           // 铱
shardregister("Mithril", 0x63d7ff);           // 秘银
shardregister("Zracohlium", 0x2d311e);        // 辐金
shardregister("Gravitonium", 0x092b06);       // 重力鎓
shardregister("Irradium", 0x30ea00);          // 镭


//nuggetregister("" , 0x);粒
nuggetregister("Cinnabar" , 0x740c0c);         // 朱砂
nuggetregister("AstralStarmetal", 0x0050b5);  // 星辉
nuggetregister("Thorium", 0x2c2c2c);          // 钍
nuggetregister("Boron", 0x5f5f5f);            // 硼
nuggetregister("Lithium", 0xcdcdcd);          // 锂
nuggetregister("Magnesium", 0xecd0ea);        // 镁

//crushedregister("" , 0x);粉碎矿石
crushedregister("Cinnabar", 0x740c0c);        // 朱砂
crushedregister("Nickel", 0xe8dd9c);          // 镍
crushedregister("Aluminum", 0x7b5848);        // 铝
crushedregister("Osmium", 0xced7e3);          // 锇
crushedregister("AstralStarmetal", 0x0050b5); // 星辉
crushedregister("Thorium", 0x2c2c2c);         // 钍
crushedregister("Boron", 0x5f5f5f);           // 硼
crushedregister("Lithium", 0xcdcdcd);         // 锂
crushedregister("Magnesium", 0xecd0ea);       // 镁
crushedregister("Iridium", 0xdddce4);         // 铱
crushedregister("Mithril", 0x63d7ff);         // 秘银
crushedregister("Zracohlium", 0x2d311e);      // 辐金
crushedregister("Gravitonium", 0x092b06);     // 重力鎓
crushedregister("Irradium", 0x30ea00);        // 镭


//dirtyregister("" , 0x);污浊的粉
dirtyregister("Cinnabar", 0x740c0c);        // 朱砂
dirtyregister("Nickel", 0xe8dd9c);          // 镍
dirtyregister("Aluminum", 0x7b5848);        // 铝
dirtyregister("Osmium", 0xced7e3);          // 锇
dirtyregister("AstralStarmetal", 0x0050b5); // 星辉
dirtyregister("Thorium", 0x2c2c2c);         // 钍
dirtyregister("Boron", 0x5f5f5f);           // 硼
dirtyregister("Lithium", 0xcdcdcd);         // 锂
dirtyregister("Magnesium", 0xecd0ea);       // 镁
dirtyregister("Iridium", 0xdddce4);         // 铱
dirtyregister("Mithril", 0x63d7ff);         // 秘银
dirtyregister("Zracohlium", 0x2d311e);      // 辐金
dirtyregister("Gravitonium", 0x092b06);     // 重力鎓
dirtyregister("Irradium", 0x30ea00);        // 镭

//dustregister("" , 0x);粉
dustregister("Cinnabar" , 0x740c0c);         // 朱砂