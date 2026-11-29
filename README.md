# Mystic Star Arcane

整合包源码位于 minecraft/，使用 Packwiz 管理，当前版本为 0.1.0-dev，Minecraft 1.12.2 / Forge 14.23.5.2860。

未映射到 CurseForge 的本地模组放在 minecraft/mods/submods/client/。GitHub Actions 在导出前会将其合并到 mods/，再生成 CurseForge 格式的整合包。

推送 dev 分支中 minecraft/ 的变更会触发构建。工作流上传解压后的 CurseForge 包 Artifact，保留 4 天；也可以在 GitHub Actions 中手动运行该工作流，但只会在 dev 分支构建。

GitHub Actions 会自动合并本地模组并导出。手动导出时，需要先把 minecraft/mods/submods/client/ 中的文件临时移到 minecraft/mods/，再在 minecraft/ 目录执行 packwiz curseforge export；导出后将文件移回，并再次运行 packwiz refresh。

minecraft/.packwizignore 与仓库 .gitignore 会排除不参与发布的本地目录和文件。
