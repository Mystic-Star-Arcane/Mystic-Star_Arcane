[CmdletBinding()]
param(
    [string] $SourceRoot,

    [string] $BaseRevision,

    [switch] $PullOnly,

    [switch] $PushOnly,

    [switch] $PublishOnly
)

$ErrorActionPreference = 'Stop'
$utf8 = [Text.UTF8Encoding]::new($false)
try {
    [Console]::InputEncoding = $utf8
    [Console]::OutputEncoding = $utf8
    $OutputEncoding = $utf8
} catch {
    # Older hosts may not expose configurable console encodings.  The CMD
    # launcher still switches the code page before invoking PowerShell.
}
$env:PYTHONUTF8 = '1'
$modeCount = @($PullOnly.IsPresent, $PushOnly.IsPresent, $PublishOnly.IsPresent) | Where-Object { $_ }
$modeCount = @($modeCount).Count
if ($modeCount -ne 1) {
    throw '请选择且只能选择一种模式：-PullOnly、-PushOnly 或 -PublishOnly。'
}
$isPull = $PullOnly.IsPresent
$isPush = $PushOnly.IsPresent
$isPublish = $PublishOnly.IsPresent
$repoRoot = Split-Path -Parent $PSScriptRoot
$packRoot = Join-Path $repoRoot 'minecraft'
if (-not (Test-Path -LiteralPath (Join-Path $packRoot 'pack.toml') -PathType Leaf)) {
    throw "找不到 Packwiz 项目：$packRoot"
}
if (-not $isPublish -and [string]::IsNullOrWhiteSpace($SourceRoot)) {
    throw '拉取和推送模式必须提供游戏目录。'
}
if (-not $isPublish -and -not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "找不到游戏实例目录：$SourceRoot"
}
if ($isPush -and -not (Test-Path -LiteralPath (Join-Path $SourceRoot 'mods') -PathType Container)) {
    throw "找不到游戏实例的 mods 目录：$SourceRoot"
}

$serverBuilder = Join-Path $PSScriptRoot 'server\build.py'
if (($isPush -or $isPublish) -and -not (Test-Path -LiteralPath $serverBuilder -PathType Leaf)) {
    throw "找不到本地服务端构建脚本：$serverBuilder。拉取模式不需要生成服务端。"
}
$python = Get-Command python.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $python) { throw '同步 Packwiz 项目需要 Python 3.11 或更高版本。' }

$packwiz = Get-Command packwiz -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
$packwizExe = if ($packwiz) { $packwiz.Source } else {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'PackwizSync\packwiz.exe'),
        (Join-Path $repoRoot 'packwiz.exe'),
        (Join-Path $env:USERPROFILE 'go\bin\packwiz.exe')
    )
    $candidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
}
if (-not $packwizExe) { throw '找不到 packwiz.exe。请安装 Packwiz，或将其加入 PATH。' }

$repoBranch = & git -C $repoRoot branch --show-current
if ($LASTEXITCODE -ne 0 -or $repoBranch -ne 'dev') { throw 'Packwiz 仓库必须位于 dev 分支。' }
$remote = & git -C $repoRoot remote get-url --push origin
if ($LASTEXITCODE -ne 0) { throw '请先设置 origin 远程仓库。' }
$gitDir = & git -C $repoRoot rev-parse --absolute-git-dir
if ($LASTEXITCODE -ne 0) { throw '无法定位 Git 目录。' }

$pushOptions = @('-c', 'http.lowSpeedLimit=1', '-c', 'http.lowSpeedTime=30')
if ($remote -match '^https?://' -and -not ($env:HTTPS_PROXY -or $env:HTTP_PROXY -or $env:ALL_PROXY)) {
    $null = & git -C $repoRoot config --get remote.origin.proxy
    if ($LASTEXITCODE -eq 1) {
        $null = & git -C $repoRoot config --get-urlmatch http.proxy $remote
        if ($LASTEXITCODE -eq 1) {
            $remoteUri = [uri] $remote
            $proxy = [Net.WebRequest]::GetSystemWebProxy().GetProxy($remoteUri)
            if ($proxy -and $proxy -ne $remoteUri) {
                $pushOptions += @('-c', "http.proxy=$($proxy.AbsoluteUri)")
            }
        }
    }
}

function Save-SyncState([string] $Revision) {
    $state = [IO.File]::ReadAllText($nextState, [Text.Encoding]::UTF8) | ConvertFrom-Json
    $state.revision = $Revision
    [IO.File]::WriteAllText($nextState, ($state | ConvertTo-Json -Depth 4 -Compress), [Text.UTF8Encoding]::new($false))
    Move-Item -LiteralPath $nextState -Destination $stateFile -Force
}

function Update-RemoteBranches {
    & git -C $repoRoot @pushOptions fetch --no-tags --prune origin
    if ($LASTEXITCODE -ne 0) { throw '无法拉取 origin。请检查网络或 Git 代理后重试。' }
}

function Get-PendingPackPaths {
    $tracked = @(& git -C $repoRoot -c core.quotePath=false diff --name-only HEAD -- minecraft)
    if ($LASTEXITCODE -ne 0) { throw '无法列出本地 Packwiz 更改。' }
    $untracked = @(& git -C $repoRoot -c core.quotePath=false ls-files --others --exclude-standard -- minecraft)
    if ($LASTEXITCODE -ne 0) { throw '无法列出未跟踪的 Packwiz 文件。' }
    @($tracked + $untracked) |
        Where-Object { $_ -and $_ -like 'minecraft/*' } |
        Sort-Object -Unique
}

function New-PendingPackSnapshot([string[]] $Paths) {
    if (-not $Paths) { return $null }
    $root = Join-Path ([IO.Path]::GetTempPath()) ('msa-pack-local-' + [guid]::NewGuid().ToString('N'))
    $null = New-Item -ItemType Directory -Path $root
    $items = @()
    foreach ($gitPath in $Paths) {
        $relative = $gitPath.Substring('minecraft/'.Length)
        $source = Join-Path $packRoot ($relative -replace '/', '\')
        $tracked = $false
        $null = & git -C $repoRoot ls-files --error-unmatch -- $gitPath 2>$null
        if ($LASTEXITCODE -eq 0) { $tracked = $true }
        $exists = Test-Path -LiteralPath $source -PathType Leaf
        $snapshotPath = Join-Path $root ($relative -replace '/', '\')
        if ($exists) {
            $parent = Split-Path -Parent $snapshotPath
            $null = New-Item -ItemType Directory -Path $parent -Force
            Copy-Item -LiteralPath $source -Destination $snapshotPath -Force
        }
        $status = (@(& git -C $repoRoot status --porcelain=v1 -- $gitPath) -join ' ').Trim()
        $items += [pscustomobject]@{
            GitPath = $gitPath
            Relative = $relative
            Source = $source
            Snapshot = $snapshotPath
            Tracked = $tracked
            Exists = $exists
            Status = $status
            Decision = 'local'
        }
    }
    [pscustomobject]@{ Root = $root; Items = $items }
}

function Prepare-PendingPackSnapshot($Snapshot) {
    if (-not $Snapshot) { return }
    & git -C $repoRoot restore --source=HEAD --staged --worktree -- minecraft
    if ($LASTEXITCODE -ne 0) { throw '无法暂时清理本地 Packwiz 更改。' }
    foreach ($item in $Snapshot.Items) {
        if (-not $item.Tracked -and $item.Exists -and (Test-Path -LiteralPath $item.Source -PathType Leaf)) {
            Remove-Item -LiteralPath $item.Source -Force
        }
    }
}

function Ask-PendingPackConflict($Item) {
    Write-Host "`n检测到 Packwiz 未提交冲突：$($Item.Relative)"
    Write-Host "本地状态：$($Item.Status)"
    Write-Host 'Y = 使用远程版本（放弃此文件的未提交内容）'
    Write-Host 'N = 保留本地版本（继续保留此文件的未提交内容）'
    while ($true) {
        $answer = (Read-Host '请输入 Y 或 N').Trim().ToUpperInvariant()
        if ($answer -eq 'Y') { return 'remote' }
        if ($answer -eq 'N') { return 'local' }
        Write-Host '请输入 Y 或 N。'
    }
}

function Resolve-PendingPackConflicts($Snapshot, [string] $Base, [string] $Target) {
    if (-not $Snapshot) { return }
    foreach ($item in $Snapshot.Items) {
        & git -C $repoRoot diff --quiet $Base $Target -- $item.GitPath
        if ($LASTEXITCODE -eq 0) {
            $item.Decision = 'local'
            continue
        }
        if ($LASTEXITCODE -ne 1) { throw "无法比较远程 Packwiz 更改：$($item.Relative)" }
        $item.Decision = Ask-PendingPackConflict $item
    }
    foreach ($item in $Snapshot.Items) {
        if ($item.Decision -ne 'local') { continue }
        $destination = $item.Source
        if ($item.Exists) {
            $parent = Split-Path -Parent $destination
            $null = New-Item -ItemType Directory -Path $parent -Force
            Copy-Item -LiteralPath $item.Snapshot -Destination $destination -Force
        } elseif (Test-Path -LiteralPath $destination -PathType Leaf) {
            Remove-Item -LiteralPath $destination -Force
        }
    }
}

function Restore-PendingPackSnapshot($Snapshot) {
    if (-not $Snapshot) { return }
    foreach ($item in $Snapshot.Items) {
        $destination = $item.Source
        if ($item.Exists) {
            $parent = Split-Path -Parent $destination
            $null = New-Item -ItemType Directory -Path $parent -Force
            Copy-Item -LiteralPath $item.Snapshot -Destination $destination -Force
        } elseif (Test-Path -LiteralPath $destination -PathType Leaf) {
            Remove-Item -LiteralPath $destination -Force
        }
    }
}

function Remove-PendingPackSnapshot($Snapshot) {
    if (-not $Snapshot -or -not (Test-Path -LiteralPath $Snapshot.Root)) { return }
    $resolvedRoot = (Resolve-Path -LiteralPath $Snapshot.Root).ProviderPath
    $resolvedTemp = (Resolve-Path -LiteralPath ([IO.Path]::GetTempPath())).ProviderPath.TrimEnd('\') + '\'
    if ($resolvedRoot.StartsWith($resolvedTemp, [StringComparison]::OrdinalIgnoreCase)) {
        Remove-Item -LiteralPath $resolvedRoot -Recurse -Force
    }
}

try {
    $syncLock = [IO.File]::Open((Join-Path $gitDir 'sync-to-packwiz.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    throw '已有一个 Packwiz 同步任务正在运行。'
}
$nextState = $null
$pendingPackSnapshot = $null
$pendingPackResolved = $false
try {
    $pending = & git -C $repoRoot status --porcelain
    if ($LASTEXITCODE -ne 0) { throw '无法检查 Packwiz 工作区。' }
    $pendingPackPaths = @(Get-PendingPackPaths)
    if ($pendingPackPaths -and $isPublish) {
        throw '发布模式只使用已提交的 Packwiz 项目。请先提交或暂存本地 minecraft 更改。'
    }
    if ($pending) {
        $unmerged = & git -C $repoRoot ls-files --unmerged
        if ($LASTEXITCODE -ne 0) { throw '无法检查 Git 冲突。' }
        if ($unmerged) { throw '请先解决 Git 冲突，再进行同步。' }
        if ($isPublish) { throw '发布模式只使用已提交的整合包。请先提交或暂存更改。' }
        Write-Warning '工作区在 minecraft/ 之外存在本地更改；除非与远程更改重叠，否则 Git 会保留它们。'
    }
    if ($pendingPackPaths) {
        $pendingPackSnapshot = New-PendingPackSnapshot $pendingPackPaths
        Prepare-PendingPackSnapshot $pendingPackSnapshot
    }

    $baseFile = $null
    if (-not $isPublish) {
        $SourceRoot = (Resolve-Path -LiteralPath $SourceRoot).ProviderPath
        $sha = [Security.Cryptography.SHA256]::Create()
        try {
            $instanceId = [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($SourceRoot.ToUpperInvariant()))).Replace('-', '')
        } finally {
            $sha.Dispose()
        }
        $baseFile = Join-Path $gitDir "packwiz-sync-base-$instanceId"
        $stateFile = "$baseFile.json"
        $nextState = "$stateFile.next"
        if (-not $BaseRevision -and (Test-Path -LiteralPath $stateFile -PathType Leaf)) {
            $BaseRevision = ([IO.File]::ReadAllText($stateFile, [Text.Encoding]::UTF8) | ConvertFrom-Json).revision
        }
        if (-not $BaseRevision -and (Test-Path -LiteralPath $baseFile -PathType Leaf)) {
            $BaseRevision = [IO.File]::ReadAllText($baseFile).Trim()
        }
        if (-not $BaseRevision) {
            throw '此游戏实例没有同步基准。请查看 README.md，并将 -BaseRevision 设置为该实例所基于的 dev 提交。'
        }

    }

    Write-Host '正在拉取远程 dev 的最新更改……'
    Update-RemoteBranches
    $remoteDev = & git -C $repoRoot rev-parse --verify refs/remotes/origin/dev
    if ($LASTEXITCODE -ne 0) { throw '找不到远程 origin/dev 分支。' }
    if (-not $isPublish) {
        $base = & git -C $repoRoot rev-parse --verify --end-of-options "${BaseRevision}^{commit}"
        if ($LASTEXITCODE -ne 0) { throw '无法读取游戏实例的基准提交。请使用 -BaseRevision 传入正确的 dev 提交。' }
    }
    & git -C $repoRoot merge --ff-only --no-autostash $remoteDev
    if ($LASTEXITCODE -ne 0) {
        throw '无法将 dev 快进到 origin/dev。请先处理上方的 Git 错误后重试；本次没有推送任何内容。'
    }

    if ($pendingPackSnapshot) {
        Resolve-PendingPackConflicts $pendingPackSnapshot $BaseRevision $remoteDev
    }

    $remoteAdvanced = $false
    if (-not $isPublish) {
        $pulled = $remoteDev
        if ($isPush) {
            $pulled = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -ne 0) { throw '无法读取拉取到的 dev 提交。' }
            $remoteAdvanced = $remoteDev -ne $base
        }
        & git -C $repoRoot merge-base --is-ancestor $base $pulled
        if ($LASTEXITCODE -ne 0) { throw '游戏实例的基准提交不在 dev 历史中。请提供该实例实际基于的 dev 提交。' }
        $updateGame = Join-Path $PSScriptRoot 'UpdateGameFromDev.py'
        $options = @()
        if ($isPull) { $options += '--pull-only' }
        if ($isPush) { $options += '--push-only' }
        $modeLabel = if ($isPull) { '远程 Packwiz 到游戏' } else { '游戏到 Packwiz' }
        Write-Host "正在同步：$modeLabel；游戏目录：$SourceRoot"
        & $python.Source $updateGame $repoRoot $SourceRoot $base $pulled --packwiz $packwizExe --state $stateFile --next-state $nextState @options
        if ($LASTEXITCODE -ne 0) { throw '无法同步游戏与 dev；本次没有提交或推送任何内容。' }
        if ($isPull) {
            Save-SyncState $pulled
            $pendingPackResolved = $true
            Write-Host '游戏已从 dev 更新；本次没有推送内容。'
            return
        }

        Write-Host '正在刷新 Packwiz 索引并提交整合包……'
        Push-Location -LiteralPath $packRoot
        try {
            & $packwizExe refresh --build
            if ($LASTEXITCODE -ne 0) { throw "Packwiz 刷新失败（退出代码：$LASTEXITCODE）。" }
        } finally {
            Pop-Location
        }
        & git -C $repoRoot add -A -- minecraft
        if ($LASTEXITCODE -ne 0) { throw '无法暂存 Packwiz 文件。' }
        # After staging new and deleted paths, re-read tracked contents even when
        # an editor preserved the size and mtime or the index marked them unchanged.
        & git -C $repoRoot add --renormalize -- minecraft
        if ($LASTEXITCODE -ne 0) { throw '无法重新检查已跟踪的 Packwiz 文件内容。' }
        & git -C $repoRoot diff --cached --quiet -- minecraft
        $packStageExit = $LASTEXITCODE
        if ($packStageExit -eq 1) {
            & git -C $repoRoot commit --only -m 'Sync Mystic Star Arcane pack from the game instance' -- minecraft
            if ($LASTEXITCODE -ne 0) { throw '无法提交 Packwiz 文件。' }
        } elseif ($packStageExit -ne 0) {
            throw '无法检查 Packwiz 文件是否发生更改。'
        } else {
            $revision = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -ne 0) { throw '无法读取 dev 提交。' }
            if ($baseFile -and -not ($isPush -and $remoteAdvanced)) {
                Save-SyncState $revision
            }
            $pendingPackResolved = $true
            Write-Host '没有需要提交或推送的更改。'
            return
        }
    }

    $revision = & git -C $repoRoot rev-parse HEAD
    if ($LASTEXITCODE -ne 0) { throw '无法读取 dev 提交。' }
    if ($baseFile) {
        if (-not ($isPush -and $remoteAdvanced)) {
            Save-SyncState $revision
        } else {
            if ($nextState -and [IO.File]::Exists($nextState)) { [IO.File]::Delete($nextState) }
            Write-Host '推送期间远程 dev 发生了变化；本次没有把远程文件写入游戏。下一次推送前请先运行 PullFromPackwiz。'
        }
    }
    $trackedTools = & git -C $repoRoot ls-tree --name-only $revision -- tools/server
    if ($LASTEXITCODE -ne 0 -or $trackedTools) { throw 'dev 提交不能包含本地 tools/server 目录。' }

    Write-Host "正在根据 dev 提交 $revision 构建服务端……"
    $tempRoot = (Resolve-Path -LiteralPath ([IO.Path]::GetTempPath())).ProviderPath
    $buildRoot = (New-Item -ItemType Directory -Path (Join-Path $tempRoot ('msa-' + [guid]::NewGuid().ToString('N')))).FullName
    try {
        $archive = Join-Path $buildRoot 'dev.zip'
        $snapshot = Join-Path $buildRoot 'dev'
        $serverPack = Join-Path $buildRoot 'server'
        & git -C $repoRoot archive --format=zip "--output=$archive" $revision minecraft .github/workflows/server_build.yml
        if ($LASTEXITCODE -ne 0) { throw '无法导出已提交的 dev 整合包。' }
        & $python.Source -m zipfile -e $archive $snapshot
        if ($LASTEXITCODE -ne 0) { throw '无法解压已提交的 dev 整合包。' }
        & $python.Source $serverBuilder (Join-Path $snapshot 'minecraft') $serverPack --packwiz $packwizExe --revision $revision
        if ($LASTEXITCODE -ne 0) { throw '无法构建服务端整合包。' }
        Copy-Item -LiteralPath (Join-Path $snapshot '.github') -Destination (Join-Path $serverPack '.github') -Recurse

        Update-RemoteBranches
        & git -C $repoRoot merge-base --is-ancestor refs/remotes/origin/dev $revision
        if ($LASTEXITCODE -ne 0) {
            throw '同步期间远程 dev 已前进，或无法完成校验。本地 dev 提交已保存，请先整合 origin/dev 后重试。'
        }
        $serverParent = & git -C $repoRoot rev-parse --verify --quiet refs/remotes/origin/Server
        if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne 1) { throw '无法读取 Server 分支的最新提交。' }
        $parents = @()
        $previousTree = $null
        if ($serverParent) {
            & git -C $repoRoot cat-file -e "${serverParent}:BUILD.txt"
            if ($LASTEXITCODE -ne 0) { throw '远程 Server 分支不包含已生成的服务端整合包。' }
            $previousTree = & git -C $repoRoot rev-parse "${serverParent}^{tree}"
            if ($LASTEXITCODE -ne 0) { throw '无法读取之前的 Server 文件树。' }
            $parents = @('-p', $serverParent)
        }

        # Use a temporary Git index so generating Server never stages files on dev.
        $previousIndex = $env:GIT_INDEX_FILE
        $env:GIT_INDEX_FILE = Join-Path $buildRoot 'server.index'
        try {
            & git -C $serverPack "--git-dir=$gitDir" "--work-tree=$serverPack" add --all --force
            if ($LASTEXITCODE -ne 0) { throw '无法暂存生成的服务端整合包。' }
            $serverTree = & git -C $repoRoot write-tree
            if ($LASTEXITCODE -ne 0) { throw '无法写入生成的 Server 文件树。' }
        } finally {
            $env:GIT_INDEX_FILE = $previousIndex
        }
        $serverCommit = $serverParent
        if ($serverTree -ne $previousTree) {
            $serverCommit = & git -C $repoRoot commit-tree $serverTree @parents -m "Generate server pack from dev $($revision.Substring(0, 12))"
            if ($LASTEXITCODE -ne 0) { throw '无法提交生成的服务端整合包。' }
        }

        Write-Host '正在将 dev 和 Server 推送到 origin……'
        & git -C $repoRoot @pushOptions push --atomic origin "${revision}:refs/heads/dev" "${serverCommit}:refs/heads/Server"
        if ($LASTEXITCODE -ne 0) { throw '推送失败。本地 dev 提交已保存；请处理上方的 Git 错误后重新运行同步。' }
        $pendingPackResolved = $true
        Write-Host '推送完成。'
    } finally {
        $resolvedBuildRoot = (Resolve-Path -LiteralPath $buildRoot).ProviderPath
        if ($resolvedBuildRoot -eq $buildRoot -and (Split-Path -Parent $resolvedBuildRoot) -eq $tempRoot) {
            Remove-Item -LiteralPath $resolvedBuildRoot -Recurse -Force
        }
    }
} finally {
    if ($nextState -and [IO.File]::Exists($nextState)) { [IO.File]::Delete($nextState) }
    if ($pendingPackSnapshot) {
        if (-not $pendingPackResolved) {
            try {
                Restore-PendingPackSnapshot $pendingPackSnapshot
            } catch {
                Write-Warning "恢复本地 Packwiz 未提交文件失败：$($_.Exception.Message)"
            }
        }
        Remove-PendingPackSnapshot $pendingPackSnapshot
    }
    $syncLock.Dispose()
}
