# Mystic Star Arcane

整合包源码位于 `minecraft/`，使用 Packwiz 管理，当前版本为 0.1.0-dev，Minecraft 1.12.2 / Forge 14.23.5.2860。

推送 `dev` 分支中 `minecraft/` 的变更会触发客户端构建。GitHub Actions 会合并 `minecraft/mods/submods/` 里的本地 JAR 并生成 CurseForge 包；Artifact 保留 4 天，亦可在 `dev` 分支手动构建。

手动导出时，把 `minecraft/mods/submods/` 下的 JAR 临时合并到 `minecraft/mods/`，在 `minecraft/` 运行 `packwiz curseforge export`。导出后将 JAR 移回，并运行 `packwiz refresh`。

## 同步游戏与 dev

- **从远程拉取到游戏：**退出游戏后，双击游戏实例目录里的 `PullFromPackwiz.cmd`。它只获取并快进合并 `origin/dev`，再把远程 Packwiz 内容更新到游戏目录，不读取本地游戏变更，也不会提交或推送。
- **把游戏变更推送到远程：**退出游戏后，双击 `PushToPackwiz.cmd`。它会先获取并快进合并远程 `dev`，但不会把远程文件写回游戏；随后只读取游戏目录的变更，更新 Packwiz、提交 `dev`、生成并推送 `Server`。如果远程同一文件也发生了不同修改，脚本会在窗口中逐项询问保留远程还是本地版本。
- 原来的 `SyncToPackwiz.cmd` 仍保留作兼容入口；不带参数时等同于 `PushToPackwiz.cmd`，带 `-PullOnly` 时等同于 `PullFromPackwiz.cmd`。

同步 `config/`（游戏实例的 `relauncher.json` 除外）、`mods/`、`resources/`、`scripts/`、`groovy/`、`neofontrender/`、`agents/`，也继续同步资源包等原有发行内容。整合包自带的 Relauncher 初始配置保留；同步不会覆盖实例内的这份文件。

本地 JAR 按完整文件的 SHA-256 比较，同名、同大小、同修改时间的换版也会被发现。CurseForge 模组通过 `.pw.toml` 锁定精确版本并校验下载。新模组会尝试匹配 CurseForge；可随包分发的本地 JAR 存放在 `minecraft/mods/submods/client/`，拉取后放入游戏的 `mods/`。控制台会列出变化的模组及它们的哈希。

配置、脚本等按内容比较。少数配置里的自动时间戳、版本检查时间单独变化时，不会触发同步或冲突；同一文件里的实际设置修改仍会同步。

以下本地配置不再纳入同步，远程 `dev` 中也不保留它们：

`config/AppliedEnergistics2/CustomRecipes.cfg`、`config/AppliedEnergistics2/items.csv`、`config/jei/jei.cfg`、`config/jei/worldSettings.cfg`、`config/teamreborn/configData.nbt`。

已同步过的文件可以从任一端删除，另一端会同步删除。首次同步时，游戏实例中缺少的必需文件会补齐；未安装的可选模组不会被当作删除。只拉取时会保留本机独有的修改。已禁用的 JAR 不会作为新模组发布。

`fancymenu_setups`、`shaderpacks`、OpenComputers 的三个本机 DLL、`mods/memory_repo`、`mods/1.12.2`、Create 的 `.jar.meta`、存档、日志和 Cleanroom 的用户目录仍不参与同步。

整合包通过 CurseForge 锁定 `Scalar Legacy 1.0.1`。它运行时下载到 `mods/1.12.2/` 的 Scala 依赖不单独跟踪、打包或同步。

### 首次设置与多人协作

需要 Git、Python 3.11 以上和 Packwiz。第一次使用时，在游戏实例目录运行以下命令，把 `<commit>` 换成**这份游戏实例所基于的 `dev` 提交**。成功后，脚本会记住该实例的同步基准；以后无需重复传入。

```powershell
.\PullFromPackwiz.cmd -BaseRevision "<commit>"
```

如果两边把同一个文件或模组改成了不同内容，同步会在窗口中逐项显示冲突。输入 `Y` 使用远程版本，输入 `N` 保留本地版本；Packwiz 工作区中已暂存但未提交的文件也会进入同样的提示流程。如果锁定版本的 JAR 无法自动下载，按提示补齐那个精确版本再重试。

在 `PullFromPackwiz.cmd` 中，`Y` 会把远程内容写入游戏，`N` 保留游戏内容；在 `PushToPackwiz.cmd` 中，`Y` 保留远程内容，`N` 才会把游戏内容写回 Packwiz。

如果本地与远程 `dev` 已分别提交、历史分叉，先在 Git 中整合后重试。发布前会再次检查远程提交；如果队友抢先推送，本地提交会保留。

### 服务端

发布需要本机的 `tools/server/`，该目录不纳入 `dev`。其中 `exclude.toml` 管理服务端要排除的模组和配置；纯客户端本地 JAR 加入整合包时需更新该本地清单。`Server` 分支由脚本生成，其 Artifact 保留 14 天。下载和开服步骤见 `Server` 分支的 README。
