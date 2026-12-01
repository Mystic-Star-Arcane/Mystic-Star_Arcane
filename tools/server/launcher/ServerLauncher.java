import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.channels.FileChannel;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.security.MessageDigest;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.List;
import java.util.Properties;

class ServerLauncher {
    private static final String CLEANROOM = "0.6.5-alpha";
    private static final String PACKWIZ = "v0.5.14";
    private static final String BOOTSTRAP = "v0.0.3";
    private static final Path TOOLS = Path.of(".server-tools");
    private static final Path SERVER = Path.of("cleanroom-" + CLEANROOM + ".jar");
    private static final Path MINECRAFT = Path.of("minecraft_server.1.12.2.jar");
    private static final Path MARKER = TOOLS.resolve("installed.txt");
    private static final Path LOADER_MARKER = TOOLS.resolve("cleanroom-" + CLEANROOM + ".installed");
    private static final Path JAVA = Path.of(System.getProperty("java.home"), "bin", "java");

    public static void main(String[] args) throws Exception {
        if (args.length > 1 || args.length == 1 && !args[0].equals("--install-only")) {
            throw new IllegalArgumentException("Usage: StartServer [--install-only]");
        }
        if (!Files.isRegularFile(Path.of("pack", "pack.toml"))) {
            throw new IOException("Cannot find pack/pack.toml. Extract the whole server package first.");
        }
        Files.createDirectories(TOOLS);
        try (var channel = FileChannel.open(TOOLS.resolve("server.lock"), StandardOpenOption.CREATE, StandardOpenOption.WRITE);
             var lock = channel.tryLock()) {
            if (lock == null) throw new IOException("The server is already running or being installed in this folder.");
            install();
            if (args.length == 0 && hasAcceptedEula()) {
                runJava("-Xms" + System.getenv().getOrDefault("JAVA_MIN_HEAP", "2G"),
                        "-Xmx" + System.getenv().getOrDefault("JAVA_MAX_HEAP", "6G"),
                        "-Djava.awt.headless=true", "--enable-native-access=ALL-UNNAMED", "-jar", SERVER.toString(), "nogui");
            }
        }
    }

    private static void install() throws Exception {
        String build = CLEANROOM + "\n" + digest(Path.of("pack", "index.toml"), "SHA-256") + "\n";
        boolean loaderInstalled = Files.isRegularFile(LOADER_MARKER) && Files.isRegularFile(SERVER)
                && Files.isRegularFile(MINECRAFT) && Files.isDirectory(Path.of("libraries"));
        if (loaderInstalled && Files.isRegularFile(MARKER) && build.equals(Files.readString(MARKER))) return;

        var http = HttpClient.newBuilder().followRedirects(HttpClient.Redirect.NORMAL).connectTimeout(Duration.ofSeconds(20)).build();
        var installer = download(http, "packwiz-installer.jar", "packwiz/packwiz-installer", PACKWIZ,
                "c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598");
        var bootstrap = download(http, "packwiz-installer-bootstrap.jar", "packwiz/packwiz-installer-bootstrap", BOOTSTRAP,
                "a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c");
        String clientMods = System.getenv("MYSTIC_CLIENT_MODS");
        if (clientMods != null && !clientMods.isBlank()) reuseClientMods(Path.of(clientMods));
        runJava("-Djava.awt.headless=true", "-jar", bootstrap.toString(), "--bootstrap-main-jar", installer.toString(),
                "--bootstrap-no-update", "--no-gui", "--side", "server", "--meta-file", ".server-tools/packwiz.json", "./pack/pack.toml");
        ServerFixes.apply();

        if (!loaderInstalled) {
            var cleanroom = download(http, "cleanroom-" + CLEANROOM + "-installer.jar", "CleanroomMC/Cleanroom", CLEANROOM,
                    "5b8463b85c39809d60f3b1efc675cf32857523bae92029e70696d954454fdf93");
            runJava("-Djava.awt.headless=true", "-jar", cleanroom.toString(), "--installServer");
            if (!Files.isRegularFile(SERVER) || !Files.isRegularFile(MINECRAFT)) {
                throw new IOException("Cleanroom installer did not produce the server files.");
            }
            Files.writeString(LOADER_MARKER, CLEANROOM);
        }
        Files.writeString(MARKER, build);
        System.out.println("Mystic Star Arcane server is installed.");
    }

    private static boolean hasAcceptedEula() throws IOException {
        Path file = Path.of("eula.txt");
        if (!Files.exists(file)) {
            Files.writeString(file, "# Read https://aka.ms/MinecraftEULA before setting eula=true.\neula=false\n");
        }
        var settings = new Properties();
        try (var reader = Files.newBufferedReader(file)) {
            settings.load(reader);
        }
        if (Boolean.parseBoolean(settings.getProperty("eula"))) return true;
        System.out.println("Read the Minecraft EULA. If you accept it, set eula=true in eula.txt and start the server again.");
        return false;
    }

    private static void reuseClientMods(Path directory) throws Exception {
        if (!Files.isDirectory(directory)) throw new IOException("MYSTIC_CLIENT_MODS is not a directory: " + directory);
        var sourceByHash = new HashMap<String, Path>();
        try (var files = Files.list(directory)) {
            for (Path file : files.filter(path -> path.getFileName().toString().endsWith(".jar")).toList()) {
                if (Files.isRegularFile(file)) sourceByHash.put(digest(file, "SHA-1"), file);
            }
        }
        Path mods = Files.createDirectories(Path.of("mods"));
        int copied = 0;
        for (String line : Files.readAllLines(Path.of("mods-lock.tsv")).stream().skip(1).toList()) {
            String[] fields = line.split("\t", -1);
            if (fields.length != 4 || !fields[0].matches("[^/\\\\:]+\\.jar")) throw new IOException("Invalid line in mods-lock.tsv");
            Path source = sourceByHash.get(fields[1]);
            Path target = mods.resolve(fields[0]);
            if (source != null && !Files.exists(target)) {
                Files.copy(source, target);
                copied++;
            }
        }
        System.out.println("Reused " + copied + " matching JARs from the client mods directory.");
    }

    private static Path download(HttpClient http, String filename, String repository, String tag, String hash) throws Exception {
        Path file = TOOLS.resolve(filename);
        if (Files.isRegularFile(file) && hash.equals(digest(file, "SHA-256"))) return file;
        URI url = URI.create("https://github.com/" + repository + "/releases/download/" + tag + "/" + filename);
        System.out.println("Downloading " + filename);
        Path temp = Files.createTempFile(TOOLS, "download-", ".tmp");
        try {
            var request = HttpRequest.newBuilder(url).timeout(Duration.ofMinutes(2)).build();
            var response = http.send(request, HttpResponse.BodyHandlers.ofFile(temp));
            if (response.statusCode() != 200 || !hash.equals(digest(temp, "SHA-256"))) {
                throw new IOException("Download or SHA-256 verification failed for " + filename + " (HTTP " + response.statusCode() + ")");
            }
            Files.move(temp, file, StandardCopyOption.REPLACE_EXISTING);
            return file;
        } finally {
            Files.deleteIfExists(temp);
        }
    }

    static String digest(Path file, String algorithm) throws Exception {
        var digest = MessageDigest.getInstance(algorithm);
        try (var stream = Files.newInputStream(file)) {
            byte[] buffer = new byte[65536];
            for (int n; (n = stream.read(buffer)) != -1;) digest.update(buffer, 0, n);
        }
        return HexFormat.of().formatHex(digest.digest());
    }

    private static void runJava(String... arguments) throws Exception {
        var command = new ArrayList<String>();
        command.add(JAVA.toString());
        command.addAll(List.of(arguments));
        var child = new ProcessBuilder(command).inheritIO().start();
        var shutdown = new Thread(child::destroy);
        Runtime.getRuntime().addShutdownHook(shutdown);
        try {
            int status = child.waitFor();
            if (status != 0) throw new IOException("Java process failed with exit code " + status);
        } finally {
            Runtime.getRuntime().removeShutdownHook(shutdown);
        }
    }
}
