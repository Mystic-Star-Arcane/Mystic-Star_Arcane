# Mystic Star Arcane

整合包源码位于 minecraft/，使用 Packwiz 管理，当前版本为 0.1.0-dev，Minecraft 1.12.2 / Forge 14.23.5.2860。

未映射到 CurseForge 的本地模组放在 minecraft/mods/submods/client/。GitHub Actions 在导出前会将其合并到 mods/，再生成 CurseForge 格式的整合包。

推送 dev 分支中 minecraft/ 的变更会触发构建。工作流上传解压后的 CurseForge 包 Artifact，保留 4 天；也可以在 GitHub Actions 中手动运行该工作流，但只会在 dev 分支构建。

GitHub Actions 会自动合并本地模组并导出。手动导出时，需要先把 minecraft/mods/submods/client/ 中的文件临时移到 minecraft/mods/，再在 minecraft/ 目录执行 packwiz curseforge export；导出后将文件移回，并再次运行 packwiz refresh。

minecraft/.packwizignore 与仓库 .gitignore 会排除不参与发布的本地目录和文件。

退出游戏后双击实例目录里的 `SyncToPackwiz.cmd`。脚本先拉取 `origin/dev`，再同步配置、脚本和资源，刷新 Packwiz 索引并提交 `dev`。脚本用同一个提交在本机生成服务端，然后一起推送 `dev` 和 `Server`。客户端整合包变更时，GitHub Actions 会导出 CurseForge 包。`Server` 分支更新时，GitHub Actions 会上传服务端 Artifact，保留 14 天。

服务端构建工具保存在本机的 `tools/server/`，其中 `exclude.toml` 管理服务端的模组和配置排除清单。构建需要 Python 3.11 或更高版本和 Packwiz。下载和开服步骤见 `Server` 分支的 README。

## 多人协作同步

运行一键发布的人需要自己的 `dev` 工作副本、游戏实例和本地 `tools/server/` 构建工具。若是第一次使用此脚本的实例，从 Packwiz 仓库根目录执行下列命令，把 `<commit>` 换成游戏文件对应的 `dev` 提交。配置后继续使用原来的 `SyncToPackwiz.cmd`。

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\SyncToPackwiz.ps1 -SourceRoot "<游戏实例目录>" -BaseRevision "<commit>"
```

同步时，只有远程修改过的文件会更新到游戏目录，本人的编辑随后同步到整合包。如果两边把同一个文件改成了不同内容，脚本列出冲突并停止提交和推送。先备份自己的修改，把冲突路径对齐到已拉取的 `minecraft/`（远程删除的文件也需在游戏目录移除），再运行同步。之后可在这个版本上重新加回自己的修改。

开始前请提交或暂存 Packwiz 仓库中的未提交改动。如果本地和远程 `dev` 已各自提交、历史分叉，先在 Git 中整合后重试。发布前会再次检查远程提交；如果队友抢先推送，现有本地提交会保留。`Server` 由脚本生成，协作修改请提交到 `dev` 或各自的工作分支。
