# Mystic Star Arcane 服务端

运行 Minecraft 1.12.2 和 Cleanroom 0.6.5-alpha，需要 64 位 JDK 25 或更高版本。`BUILD.txt` 记录此次构建对应的 `dev` 提交。

1. 从 `Server` 分支下载 ZIP，解压到独立目录。如果使用 GitHub Actions 的 Artifact，解压后同样可以启动。
2. Windows 双击 `StartServer.cmd`，Linux 执行 `bash StartServer.sh`。启动脚本优先使用 `JAVA_HOME`，其次使用 `PATH` 中的 `java`。第一次运行会通过 Packwiz 下载模组，再安装官方 Cleanroom 服务端。
3. 阅读 Minecraft EULA。如果接受，把服务端目录里 `eula.txt` 的 `eula=false` 改为 `eula=true`，再启动一次。日志出现 `Done (...)!` 后，可以使用对应 `dev` 版本的客户端连接。默认端口是 `25565`。

默认分配 2 GB 初始内存、6 GB 最大内存。可以用 `JAVA_MIN_HEAP` 和 `JAVA_MAX_HEAP` 环境变量调整，例如 `JAVA_MAX_HEAP=8G`。启动脚本支持 `--install-only`，用于只下载和安装。

如果某个 CurseForge 文件提示需要手动下载，可按 Packwiz 报错给出的链接下载准确版本，保存到服务端目录的 `mods/`，然后再次运行。也可以把 `MYSTIC_CLIENT_MODS` 环境变量设为已有客户端的 `mods` 目录，安装时会复用校验值与 `mods-lock.tsv` 相同的 JAR。

`Server` 由 `dev` 的构建工作流发布。升级前先备份服务端，解压新版到新目录，再按需要迁移存档、服务器设置和权限名单。

Shrunkgateway 1.1.1 随服务端分发。项目源代码为 [NNYYOONNIIOO/shrunkgateway](https://github.com/NNYYOONNIIOO/shrunkgateway)，MIT 许可证见 [licenses/Shrunkgateway-MIT.txt](licenses/Shrunkgateway-MIT.txt)。
