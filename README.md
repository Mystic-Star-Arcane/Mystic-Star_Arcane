# Mystic Star Arcane 服务端

运行 Minecraft 1.12.2 和 Cleanroom 0.6.5-alpha，需要 64 位 JDK 25 或更高版本。`BUILD.txt` 记录此次构建对应的 `dev` 提交。

1. 从 `Server` 分支下载 ZIP，解压到独立目录。如果使用 GitHub Actions 的 Artifact，解压后同样可以启动。
2. Windows 双击 `StartServer.cmd`，Linux 执行 `bash StartServer.sh`。启动脚本优先使用 `JAVA_HOME`，其次使用 `PATH` 中的 `java`。第一次运行会通过 Packwiz 下载模组，再安装官方 Cleanroom 服务端。
3. 阅读 Minecraft EULA。如果接受，把服务端目录里 `eula.txt` 的 `eula=false` 改为 `eula=true`，再启动一次。日志出现 `Done (...)!` 后，可以使用对应 `dev` 版本的客户端连接。默认端口是 `25565`。

窗口分别显示安装和启动的进度。安装整合包时会显示已处理的文件数。启动百分比随服务器日志中的阶段更新，出现 `Done (...)!` 时达到 100%。

服务端崩溃后会倒计时 5 秒再启动。启动途中或出现 `Done (...)!` 后的 10 秒内崩溃，计为一次快速崩溃。连续 3 次快速崩溃后停止重启，日志保存在 `logs/latest.log`，游戏生成的崩溃报告在 `crash-reports/`。稳定运行满 10 秒会重置连续崩溃次数。在控制台输入 `stop` 可正常停服，重启倒计时期间可以按 `Ctrl+C` 取消。

默认分配 2 GB 初始内存、6 GB 最大内存。可以用 `JAVA_MIN_HEAP` 和 `JAVA_MAX_HEAP` 环境变量调整，例如 `JAVA_MAX_HEAP=8G`。启动脚本支持 `--install-only`，用于只下载和安装。

如果某个 CurseForge 文件提示需要手动下载，可按 Packwiz 报错给出的链接下载准确版本，保存到服务端目录的 `mods/`，然后再次运行。也可以把 `MYSTIC_CLIENT_MODS` 环境变量设为已有客户端的 `mods` 目录，安装时会复用校验值与 `mods-lock.tsv` 相同的 JAR。

`Server` 从 `BUILD.txt` 所记录的 `dev` 提交生成。升级前先备份服务端，解压新版到新目录，再按需要迁移存档、服务器设置和权限名单。

首次安装时，启动器会自动检查服务端同级的 `.minecraft/versions/Mystic Star_Arcane/mods` 或 `.minecraft/versions/Mystic Star Arcane/mods`，只复用与服务端清单 SHA-1 一致的文件。也可通过 `MYSTIC_CLIENT_MODS` 指定客户端模组目录。独立机器若缺少 [Passable Leaves 2.0.0](https://www.curseforge.com/minecraft/mc-mods/passable-leaves/files/2566522)，请先将 `PassableLeaves-1.12.2-2.0.0.jar` 放入服务端 `mods` 目录。
