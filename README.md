# Mystic Star Arcane

整合包源码位于 `minecraft/`，使用 Packwiz 管理，当前版本为 0.1.0-dev，Minecraft 1.12.2 / Forge 14.23.5.2860。

推送 `dev` 分支中 `minecraft/` 的变更会触发客户端构建。GitHub Actions 会合并 `minecraft/mods/submods/` 里的本地 JAR 并生成 CurseForge 包；Artifact 保留 4 天，亦可在 `dev` 分支手动构建。

手动导出时，把 `minecraft/mods/submods/` 下的 JAR 临时合并到 `minecraft/mods/`，在 `minecraft/` 运行 `packwiz curseforge export`。导出后将 JAR 移回，并运行 `packwiz refresh`。

## 同步游戏与 dev

- **双向同步并发布：**退出游戏后，双击游戏实例目录里的 `SyncToPackwiz.cmd`。脚本先拉取 `origin/dev`，把队友修改更新到游戏，再把游戏改动同步到 Packwiz，提交 `dev`，生成并推送 `Server`。
- **只拉取到游戏：**在游戏实例目录打开 PowerShell，运行 `.\SyncToPackwiz.cmd -PullOnly`。此模式无需 `tools/server/`，也不会提交或推送你的游戏改动。直接在仓库里运行 `git pull` 只会更新仓库；用这个命令才能同时更新游戏目录。

同步 `config/`（游戏实例的 `relauncher.json` 除外）、`mods/`、`resources/`、`scripts/`、`groovy/`、`fontfiles/`、`agents/`，也继续同步资源包等原有发行内容。整合包自带的 Relauncher 初始配置保留；同步不会覆盖实例内的这份文件。

本地 JAR 按完整文件的 SHA-256 比较，同名、同大小、同修改时间的换版也会被发现。CurseForge 模组通过 `.pw.toml` 锁定精确版本并校验下载。新模组会尝试匹配 CurseForge；可随包分发的本地 JAR 存放在 `minecraft/mods/submods/client/`，拉取后放入游戏的 `mods/`。控制台会列出变化的模组及它们的哈希。

配置、脚本等按内容比较。少数配置里的自动时间戳、版本检查时间、JEI 当前搜索词单独变化时，不会触发同步或冲突；同一文件里的实际设置修改仍会同步。

已同步过的文件可以从任一端删除，另一端会同步删除。首次同步时，游戏实例中缺少的必需文件会补齐；未安装的可选模组不会被当作删除。只拉取时会保留本机独有的修改。已禁用的 JAR 不会作为新模组发布。

`fancymenu_setups`、`shaderpacks`、OpenComputers 的三个本机 DLL、`mods/memory_repo`、`mods/1.12.2`、Create 的 `.jar.meta`、存档、日志和 Cleanroom 的用户目录仍不参与同步。

整合包通过 CurseForge 锁定 `Scalar Legacy 1.0.1`。它运行时下载到 `mods/1.12.2/` 的 Scala 依赖不单独跟踪、打包或同步。

### 首次设置与多人协作

需要 Git、Python 3.11 以上和 Packwiz。第一次使用时，在游戏实例目录运行以下命令，把 `<commit>` 换成**这份游戏实例所基于的 `dev` 提交**。成功后，脚本会记住该实例的同步基准；以后无需重复传入。

```powershell
.\SyncToPackwiz.cmd -PullOnly -BaseRevision "<commit>"
```

如果两边把同一个文件或模组改成了不同内容，同步会列出冲突并停止。先备份自己的修改，再决定保留哪一份。如果锁定版本的 JAR 无法自动下载，按提示补齐那个精确版本再重试。

如果本地与远程 `dev` 已分别提交、历史分叉，先在 Git 中整合后重试。发布前会再次检查远程提交；如果队友抢先推送，本地提交会保留。

### 服务端

发布需要本机的 `tools/server/`，该目录不纳入 `dev`。其中 `exclude.toml` 管理服务端要排除的模组和配置；纯客户端本地 JAR 加入整合包时需更新该本地清单。`Server` 分支由脚本生成，其 Artifact 保留 14 天。下载和开服步骤见 `Server` 分支的 README。
