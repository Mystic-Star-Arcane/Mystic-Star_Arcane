import java.io.IOException;
import java.lang.classfile.ClassFile;
import java.lang.classfile.ClassTransform;
import java.lang.classfile.CodeTransform;
import java.lang.classfile.Interfaces;
import java.lang.classfile.MethodModel;
import java.lang.classfile.MethodTransform;
import java.lang.classfile.instruction.InvokeInstruction;
import java.lang.constant.ClassDesc;
import java.lang.constant.ConstantDescs;
import java.lang.constant.MethodTypeDesc;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.zip.ZipEntry;

class ServerFixes {
    static void apply() throws Exception {
        // Forge reflects over the hammer's block break subscriber on the server.
        // The tooltip method requires a class that exists only on the client.
        patchJar("HexCastingLegacy-0.1.6-1.12.2.jar", "970110a08a60fd8d6f83081d31d1f3b2e495731d",
                "hex-server-tooltip", "at/petra_k/hexcasting/common/item/ItemJewelerHammer.class", (builder, element) -> {
                    if (element instanceof MethodModel method && method.methodName().equalsString("func_77624_a")
                            && method.methodType().stringValue().contains("Lnet/minecraft/client/util/ITooltipFlag;")) return;
                    builder.with(element);
                });

        // Baubles EX shares module configuration on both sides, but ConfigRecord
        // implements a client resource reload listener in this release.
        ClassTransform removeReloadListener = (builder, element) -> {
            if (element instanceof Interfaces) return;
            if (element instanceof MethodModel method && method.methodName().equalsString("onResourceManagerReload")) return;
            builder.with(element);
        };
        CodeTransform removeModelRefresh = (builder, element) -> {
            if (element instanceof InvokeInstruction call && call.owner().asInternalName().equals("baubles/client/model/Models")
                    && call.name().equalsString("loadModel") && call.type().equalsString("()V")) return;
            builder.with(element);
        };
        patchJar("BaublesEX-1.12.2-2.3.7.jar", "51e1cc2e70601ac34c595f772a80e547f57fa138",
                "baubles-server-config", "baubles/common/config/ConfigRecord.class", removeReloadListener.andThen(
                        ClassTransform.transformingMethods(method -> method.methodName().equalsString("reload"),
                                MethodTransform.transformingCode(removeModelRefresh))));

        // The vector overload of Minecraft's coordinate seed helper is client-only.
        // Use the same implementation on the server by passing its three coordinates.
        ClassDesc vector = ClassDesc.of("net.minecraft.util.math.Vec3i");
        ClassDesc math = ClassDesc.of("net.minecraft.util.math.MathHelper");
        var coordinate = MethodTypeDesc.of(ConstantDescs.CD_int);
        var seed = MethodTypeDesc.of(ConstantDescs.CD_long, ConstantDescs.CD_int, ConstantDescs.CD_int, ConstantDescs.CD_int);
        CodeTransform useCommonSeed = (builder, element) -> {
            if (element instanceof InvokeInstruction call && call.owner().asInternalName().equals("net/minecraft/util/math/MathHelper")
                    && call.name().equalsString("func_180186_a") && call.type().equalsString("(Lnet/minecraft/util/math/Vec3i;)J")) {
                builder.dup().invokevirtual(vector, "func_177958_n", coordinate).swap()
                        .dup().invokevirtual(vector, "func_177956_o", coordinate).swap()
                        .invokevirtual(vector, "func_177952_p", coordinate)
                        .invokestatic(math, "func_180187_c", seed);
            } else {
                builder.with(element);
            }
        };
        patchJar("FarmersDelightLegacy-1.2.0-beta3.jar", "cd8c0a4ccad1e107be89a6934e29c6bb8174c041",
                "farmers-delight-village-seed", "com/wdcftgg/farmersdelightlegacy/common/world/VillageCropRules.class",
                ClassTransform.transformingMethodBodies(useCommonSeed));
    }

    private static void patchJar(String filename, String hash, String patchId, String target, ClassTransform transform) throws Exception {
        Path file = Path.of("mods", filename);
        if (!Files.isRegularFile(file)) return;
        String marker = "META-INF/mystic-star-arcane/" + patchId;
        Path temp = Files.createTempFile(file.getParent(), "server-patch-", ".tmp");
        try {
            try (var input = new JarFile(file.toFile())) {
                if (input.getEntry(marker) != null) return;
                if (!ServerLauncher.digest(file, "SHA-1").equals(hash) || input.getEntry(target) == null) {
                    throw new IOException("Cannot apply " + patchId + " to " + filename + ". Use the exact version in mods-lock.tsv.");
                }
                try (var output = new JarOutputStream(Files.newOutputStream(temp))) {
                    for (var entry : input.stream().toList()) {
                        output.putNextEntry(new ZipEntry(entry.getName()));
                        try (var data = input.getInputStream(entry)) {
                            if (entry.getName().equals(target)) {
                                var classes = ClassFile.of();
                                output.write(classes.transformClass(classes.parse(data.readAllBytes()), transform));
                            } else {
                                data.transferTo(output);
                            }
                        }
                        output.closeEntry();
                    }
                    output.putNextEntry(new ZipEntry(marker));
                    output.closeEntry();
                }
            }
            Files.move(temp, file, StandardCopyOption.REPLACE_EXISTING);
            System.out.println("Applied " + patchId + " to " + filename);
        } finally {
            Files.deleteIfExists(temp);
        }
    }
}
