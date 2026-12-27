import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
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
import java.util.Locale;
import java.util.Properties;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;
import java.util.regex.Pattern;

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

    private static final int RESTART_SECONDS = 5;
    private static final long QUICK_CRASH_WINDOW = TimeUnit.SECONDS.toNanos(10);
    private static final int MAX_QUICK_CRASHES = 3;
    private static final Pattern PACKWIZ_COUNT = Pattern.compile("^\\((\\d+)/(\\d+)\\) Downloaded .+$");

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
            System.out.println("=== Mystic Star Arcane | Dedicated Server ===");
            install();
            if (args.length == 0 && hasAcceptedEula()) runServer();
        }
    }

    private static void install() throws Exception {
        var progress = new Progress("INSTALL");
        progress.stage(0, "Checking installation");
        String build = CLEANROOM + "\n" + digest(Path.of("pack", "index.toml"), "SHA-256") + "\n";
        boolean loaderInstalled = Files.isRegularFile(LOADER_MARKER) && Files.isRegularFile(SERVER)
                && Files.isRegularFile(MINECRAFT) && Files.isDirectory(Path.of("libraries"));
        if (loaderInstalled && Files.isRegularFile(MARKER) && build.equals(Files.readString(MARKER))) {
            progress.stage(100, "Already installed");
            return;
        }

        var http = HttpClient.newBuilder().followRedirects(HttpClient.Redirect.NORMAL).connectTimeout(Duration.ofSeconds(20)).build();
        progress.stage(5, "Preparing Packwiz");
        var installer = download(http, "packwiz-installer.jar", "packwiz/packwiz-installer", PACKWIZ,
                "c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598");
        var bootstrap = download(http, "packwiz-installer-bootstrap.jar", "packwiz/packwiz-installer-bootstrap", BOOTSTRAP,
                "a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c");
        String clientMods = System.getenv("MYSTIC_CLIENT_MODS");
        if (clientMods != null && !clientMods.isBlank()) {
            progress.stage(10, "Checking local mod files");
            reuseClientMods(Path.of(clientMods));
        } else {
            Path root = Path.of("").toAbsolutePath().getParent();
            if (root != null) {
                for (String instance : new String[]{"Mystic Star_Arcane", "Mystic Star Arcane"}) {
                    Path mods = root.resolve(".minecraft").resolve("versions").resolve(instance).resolve("mods");
                    if (Files.isDirectory(mods)) {
                        progress.stage(10, "Checking nearby client mods");
                        reuseClientMods(mods);
                        break;
                    }
                }
            }
        }

        progress.stage(20, "Installing pack files");
        try {
            runInstaller("Packwiz", line -> {
                var count = PACKWIZ_COUNT.matcher(line);
                if (count.matches()) {
                    int done = Integer.parseInt(count.group(1));
                    int total = Integer.parseInt(count.group(2));
                    if (total > 0 && done <= total) {
                        progress.count(20 + (int) (50L * done / total), "Pack files " + done + "/" + total, done == total);
                        return;
                    }
                }
                progress.log(line);
            }, "-Djava.awt.headless=true", "-jar", bootstrap.toString(), "--bootstrap-main-jar", installer.toString(),
                    "--bootstrap-no-update", "--no-gui", "--side", "server", "--meta-file", ".server-tools/packwiz.json", "./pack/pack.toml");
        } finally {
            progress.endLine();
        }
        progress.stage(71, "Applying server fixes");
        ServerFixes.apply();

        if (!loaderInstalled) {
            progress.stage(75, "Preparing Cleanroom " + CLEANROOM);
            var cleanroom = download(http, "cleanroom-" + CLEANROOM + "-installer.jar", "CleanroomMC/Cleanroom", CLEANROOM,
                    "5b8463b85c39809d60f3b1efc675cf32857523bae92029e70696d954454fdf93");
            progress.stage(80, "Installing Cleanroom");
            runInstaller("Cleanroom", line -> {
                switch (line.strip()) {
                    case "Considering Minecraft server jar" -> progress.stage(83, "Checking Minecraft server files");
                    case "Downloading libraries" -> progress.stage(87, "Installing Cleanroom libraries");
                    case "Extracting main server jar" -> progress.stage(94, "Extracting Cleanroom server");
                    case "Building Processors" -> progress.stage(97, "Finalizing Cleanroom installation");
                }
                progress.log(line);
            }, "-Djava.awt.headless=true", "-jar", cleanroom.toString(), "--installServer");
            if (!Files.isRegularFile(SERVER) || !Files.isRegularFile(MINECRAFT)) {
                throw new IOException("Cleanroom installer did not produce the server files.");
            }
            Files.writeString(LOADER_MARKER, CLEANROOM);
        }
        Files.writeString(MARKER, build);
        progress.stage(100, "Installation complete");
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
            if (response.statusCode() != 200) {
                throw new IOException("Could not download " + filename + " (HTTP " + response.statusCode() + ") from " + url);
            }
            if (!hash.equals(digest(temp, "SHA-256"))) {
                throw new IOException("SHA-256 verification failed for " + filename);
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

    private static void runServer() throws Exception {
        int quickCrashes = 0;
        while (true) {
            var attempt = new Startup();
            attempt.progress.stage(0, "Launching Minecraft server");
            var exit = runJava(attempt::log,
                    "-Xms" + System.getenv().getOrDefault("JAVA_MIN_HEAP", "2G"),
                    "-Xmx" + System.getenv().getOrDefault("JAVA_MAX_HEAP", "6G"),
                    "-Djava.awt.headless=true", "--enable-native-access=ALL-UNNAMED", "-jar", SERVER.toString(), "nogui");

            if (exit.code() == 130 || exit.code() == 143 || exit.code() == 0xC000013A
                    || (exit.code() == 0 && !attempt.reportedCrash)) {
                System.out.println("[SERVER] Stopped.");
                return;
            }

            boolean quickCrash = !attempt.ready || exit.at() - attempt.readyAt < QUICK_CRASH_WINDOW;
            quickCrashes = quickCrash ? quickCrashes + 1 : 0;
            String streak = quickCrash ? " Quick crashes: " + quickCrashes + "/" + MAX_QUICK_CRASHES + "." : "";
            System.out.println("[SERVER] Minecraft crashed (exit " + exit.code() + ")." + streak);
            if (quickCrashes >= MAX_QUICK_CRASHES) {
                throw new IOException("Automatic restarts stopped. Check logs/latest.log and crash-reports/.");
            }

            var countdown = new Progress("RESTART");
            for (int seconds = RESTART_SECONDS; seconds > 0; seconds--) {
                countdown.stage(100 * (RESTART_SECONDS - seconds) / RESTART_SECONDS,
                        "Restarting in " + seconds + "s (Ctrl+C to stop)");
                TimeUnit.SECONDS.sleep(1);
            }
            countdown.stage(100, "Restarting now");
        }
    }

    private static void runInstaller(String name, Consumer<String> output, String... arguments) throws Exception {
        int status = runJava(output, arguments).code();
        if (status != 0) throw new IOException(name + " installer exited with code " + status);
    }

    private static Exit runJava(Consumer<String> output, String... arguments) throws Exception {
        var command = new ArrayList<String>();
        command.add(JAVA.toString());
        command.add("-Dstdout.encoding=UTF-8");
        command.add("-Dstderr.encoding=UTF-8");
        command.addAll(List.of(arguments));
        // Keep Minecraft's console input so commands such as "stop" reach the server.
        var child = new ProcessBuilder(command).redirectInput(ProcessBuilder.Redirect.INHERIT).redirectErrorStream(true).start();
        var exitTime = child.onExit().thenApply(process -> System.nanoTime());
        var shutdown = new Thread(child::destroy, "stop-child-java");
        Runtime.getRuntime().addShutdownHook(shutdown);
        try (var reader = child.inputReader(StandardCharsets.UTF_8)) {
            for (String line; (line = reader.readLine()) != null; ) output.accept(line);
            return new Exit(child.waitFor(), exitTime.get());
        } finally {
            if (child.isAlive()) child.destroy();
            Runtime.getRuntime().removeShutdownHook(shutdown);
        }
    }

    private record Exit(int code, long at) {}

    private static final class Startup {
        private static final Pattern SERVER_MESSAGE = Pattern.compile(
                "\\[Server thread/(?:INFO|WARN|ERROR|FATAL)\\](?: \\[[^\\]]+\\])*: (.*)$");
        private static final Pattern DONE = Pattern.compile("^Done \\(\\d+(?:[.,]\\d+)?s\\)!");
        private static final Pattern SPAWN = Pattern.compile("^Preparing spawn area: (\\d{1,3})%");

        private final Progress progress = new Progress("STARTUP");
        private boolean ready;
        private long readyAt;
        private boolean reportedCrash;

        private void log(String line) {
            var match = SERVER_MESSAGE.matcher(line);
            if (!match.find()) {
                System.out.println(line);
                return;
            }
            String message = match.group(1);
            if (message.startsWith("Encountered an unexpected exception") || message.startsWith("This crash report has been saved to:")
                    || message.startsWith("**** FAILED TO BIND TO PORT!")) {
                reportedCrash = true;
            }

            if (!ready && DONE.matcher(message).find()) {
                readyAt = System.nanoTime();
                ready = true;
                System.out.println(line);
                progress.stage(100, "Server ready");
                return;
            }
            System.out.println(line);
            if (ready) return;
            if (message.startsWith("Starting minecraft server version ")) {
                progress.stage(25, "Loading Minecraft and mods");
            } else if (message.equals("Loading properties")) {
                progress.stage(45, "Loading server settings");
            } else if (message.startsWith("Starting Minecraft server on ")) {
                progress.stage(60, "Opening server port");
            } else if (message.startsWith("Preparing level ")) {
                progress.stage(72, "Preparing world");
            } else if (message.startsWith("Preparing start region for level ")) {
                progress.stage(80, "Preparing spawn area");
            } else {
                var spawn = SPAWN.matcher(message);
                if (spawn.find()) {
                    int percent = Math.min(100, Integer.parseInt(spawn.group(1)));
                    progress.stage(80 + 19 * percent / 100, "Preparing spawn area (" + percent + "%)");
                }
            }
        }
    }

    private static final class Progress {
        private static final int WIDTH = 20;
        // A real console can overwrite one line. Redirected output stays readable as a log.
        private static final boolean TERMINAL = System.console() != null && System.console().isTerminal();
        private final String phase;
        private int shown = -1;
        private int lineWidth;

        private Progress(String phase) {
            this.phase = phase;
        }

        private void stage(int percent, String message) {
            if (percent < shown) return;
            endLine();
            shown = percent;
            System.out.println(bar(percent, message));
        }

        private void count(int percent, String message, boolean finished) {
            if (percent < shown) return;
            if (!TERMINAL) {
                if (finished || percent >= shown + 5) stage(percent, message);
                return;
            }
            if (!finished && percent == shown && lineWidth > 0) return;
            shown = percent;
            String text = bar(percent, message);
            System.out.print("\r" + text + " ".repeat(Math.max(0, lineWidth - text.length())));
            System.out.flush();
            lineWidth = text.length();
            if (finished) endLine();
        }

        private String bar(int percent, String message) {
            int filled = percent * WIDTH / 100;
            return String.format(Locale.ROOT, "[%s%s] %3d%% %-8s %s", "=".repeat(filled), ".".repeat(WIDTH - filled), percent, phase, message);
        }

        private void log(String line) {
            endLine();
            System.out.println(line);
        }

        private void endLine() {
            if (lineWidth == 0) return;
            System.out.println();
            lineWidth = 0;
        }
    }
}
