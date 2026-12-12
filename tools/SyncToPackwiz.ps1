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
    throw 'Choose exactly one mode: -PullOnly, -PushOnly, or -PublishOnly.'
}
$isPull = $PullOnly.IsPresent
$isPush = $PushOnly.IsPresent
$isPublish = $PublishOnly.IsPresent
$repoRoot = Split-Path -Parent $PSScriptRoot
$packRoot = Join-Path $repoRoot 'minecraft'
if (-not (Test-Path -LiteralPath (Join-Path $packRoot 'pack.toml') -PathType Leaf)) {
    throw "Packwiz project not found: $packRoot"
}
if (-not $isPublish -and [string]::IsNullOrWhiteSpace($SourceRoot)) {
    throw 'SourceRoot is required for Pull and Push modes.'
}
if (-not $isPublish -and -not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Game instance directory not found: $SourceRoot"
}
if ($isPush -and -not (Test-Path -LiteralPath (Join-Path $SourceRoot 'mods') -PathType Container)) {
    throw "Expected instance mods directory not found: $SourceRoot"
}

$serverBuilder = Join-Path $PSScriptRoot 'server\build.py'
if (($isPush -or $isPublish) -and -not (Test-Path -LiteralPath $serverBuilder -PathType Leaf)) {
    throw "Local server builder not found: $serverBuilder - Pull mode does not require server generation."
}
$python = Get-Command python.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $python) { throw 'Python 3.11 or newer is required to sync the Packwiz project.' }

$packwiz = Get-Command packwiz -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
$packwizExe = if ($packwiz) { $packwiz.Source } else {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'PackwizSync\packwiz.exe'),
        (Join-Path $repoRoot 'packwiz.exe'),
        (Join-Path $env:USERPROFILE 'go\bin\packwiz.exe')
    )
    $candidates | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf } | Select-Object -First 1
}
if (-not $packwizExe) { throw 'Packwiz was not found. Install it or add it to PATH.' }

$repoBranch = & git -C $repoRoot branch --show-current
if ($LASTEXITCODE -ne 0 -or $repoBranch -ne 'dev') { throw 'The Packwiz repository must be on the dev branch.' }
$remote = & git -C $repoRoot remote get-url --push origin
if ($LASTEXITCODE -ne 0) { throw 'Set the origin remote before publishing.' }
$gitDir = & git -C $repoRoot rev-parse --absolute-git-dir
if ($LASTEXITCODE -ne 0) { throw 'Could not locate the Git directory.' }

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
    if ($LASTEXITCODE -ne 0) { throw 'Could not fetch origin. Check the network or Git proxy and retry.' }
}

function Get-PendingPackPaths {
    $tracked = @(& git -C $repoRoot -c core.quotePath=false diff --name-only HEAD -- minecraft)
    if ($LASTEXITCODE -ne 0) { throw 'Could not list local Packwiz changes.' }
    $untracked = @(& git -C $repoRoot -c core.quotePath=false ls-files --others --exclude-standard -- minecraft)
    if ($LASTEXITCODE -ne 0) { throw 'Could not list untracked Packwiz files.' }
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
    if ($LASTEXITCODE -ne 0) { throw 'Could not temporarily clear local Packwiz changes.' }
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
        if ($LASTEXITCODE -ne 1) { throw "Could not compare the remote Packwiz change: $($item.Relative)" }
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
    throw 'A Packwiz sync is already running.'
}
$nextState = $null
$pendingPackSnapshot = $null
$pendingPackResolved = $false
try {
    $pending = & git -C $repoRoot status --porcelain
    if ($LASTEXITCODE -ne 0) { throw 'Could not check the Packwiz checkout.' }
    $pendingPackPaths = @(Get-PendingPackPaths)
    if ($pendingPackPaths -and $isPublish) {
        throw 'PublishOnly uses the committed Packwiz project. Commit or set aside local minecraft changes first.'
    }
    if ($pending) {
        $unmerged = & git -C $repoRoot ls-files --unmerged
        if ($LASTEXITCODE -ne 0) { throw 'Could not check for Git conflicts.' }
        if ($unmerged) { throw 'Resolve the Git conflicts before syncing.' }
        if ($isPublish) { throw 'PublishOnly uses the committed pack. Commit or set aside changes before publishing.' }
        Write-Warning 'The checkout has local changes outside minecraft/. Git will keep them unless a remote change overlaps.'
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
            throw 'This instance has no sync base. See README.md and set -BaseRevision to the dev commit this instance was based on.'
        }

    }

    Write-Host 'Fetching the latest dev changes'
    Update-RemoteBranches
    $remoteDev = & git -C $repoRoot rev-parse --verify refs/remotes/origin/dev
    if ($LASTEXITCODE -ne 0) { throw 'The origin/dev branch was not found.' }
    if (-not $isPublish) {
        $base = & git -C $repoRoot rev-parse --verify --end-of-options "${BaseRevision}^{commit}"
        if ($LASTEXITCODE -ne 0) { throw 'Cannot read the instance base commit. Pass -BaseRevision with the correct dev commit.' }
    }
    & git -C $repoRoot merge --ff-only --no-autostash $remoteDev
    if ($LASTEXITCODE -ne 0) {
        throw "Could not fast-forward dev from origin/dev. Resolve the Git error shown above and retry. Nothing was pushed."
    }

    if ($pendingPackSnapshot) {
        Resolve-PendingPackConflicts $pendingPackSnapshot $BaseRevision $remoteDev
    }

    $remoteAdvanced = $false
    if (-not $isPublish) {
        $pulled = $remoteDev
        if ($isPush) {
            $pulled = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -ne 0) { throw 'Could not read the pulled dev commit.' }
            $remoteAdvanced = $remoteDev -ne $base
        }
        & git -C $repoRoot merge-base --is-ancestor $base $pulled
        if ($LASTEXITCODE -ne 0) { throw 'The instance base is not in the dev history. Supply the dev commit this instance was based on.' }
        $updateGame = Join-Path $PSScriptRoot 'UpdateGameFromDev.py'
        $options = @()
        if ($isPull) { $options += '--pull-only' }
        if ($isPush) { $options += '--push-only' }
        $modeLabel = if ($isPull) { 'remote pack to game' } else { 'game changes to Packwiz' }
        Write-Host "Synchronizing $modeLabel for $SourceRoot"
        & $python.Source $updateGame $repoRoot $SourceRoot $base $pulled --packwiz $packwizExe --state $stateFile --next-state $nextState @options
        if ($LASTEXITCODE -ne 0) { throw 'Could not synchronize the game and dev. No files were committed or pushed.' }
        if ($isPull) {
            Save-SyncState $pulled
            $pendingPackResolved = $true
            Write-Host 'Game updated from dev. Nothing was pushed.'
            return
        }

        Write-Host 'Refreshing the Packwiz index and committing the pack'
        Push-Location -LiteralPath $packRoot
        try {
            & $packwizExe refresh --build
            if ($LASTEXITCODE -ne 0) { throw "Packwiz refresh failed (exit code $LASTEXITCODE)." }
        } finally {
            Pop-Location
        }
        & git -C $repoRoot add -A -- minecraft
        if ($LASTEXITCODE -ne 0) { throw 'Could not stage the Packwiz files.' }
        # After staging new and deleted paths, re-read tracked contents even when
        # an editor preserved the size and mtime or the index marked them unchanged.
        & git -C $repoRoot add --renormalize -- minecraft
        if ($LASTEXITCODE -ne 0) { throw 'Could not recheck tracked Packwiz file contents.' }
        & git -C $repoRoot diff --cached --quiet -- minecraft
        $packStageExit = $LASTEXITCODE
        if ($packStageExit -eq 1) {
            & git -C $repoRoot commit --only -m 'Sync Mystic Star Arcane pack from the game instance' -- minecraft
            if ($LASTEXITCODE -ne 0) { throw 'Could not commit the Packwiz files.' }
        } elseif ($packStageExit -ne 0) {
            throw 'Could not check whether the Packwiz files changed.'
        } else {
            $revision = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -ne 0) { throw 'Could not read the dev commit.' }
            if ($baseFile -and -not ($isPush -and $remoteAdvanced)) {
                Save-SyncState $revision
            }
            $pendingPackResolved = $true
            Write-Host '没有需要提交或推送的更改。'
            return
        }
    }

    $revision = & git -C $repoRoot rev-parse HEAD
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the dev commit.' }
    if ($baseFile) {
        if (-not ($isPush -and $remoteAdvanced)) {
            Save-SyncState $revision
        } else {
            if ($nextState -and [IO.File]::Exists($nextState)) { [IO.File]::Delete($nextState) }
            Write-Host 'Remote dev changed during this Push. The game was not hydrated from those remote files; run PullFromPackwiz before the next Push.'
        }
    }
    $trackedTools = & git -C $repoRoot ls-tree --name-only $revision -- tools/server
    if ($LASTEXITCODE -ne 0 -or $trackedTools) { throw 'The dev commit must exclude the local tools/server directory.' }

    Write-Host "Building Server from dev $revision"
    $tempRoot = (Resolve-Path -LiteralPath ([IO.Path]::GetTempPath())).ProviderPath
    $buildRoot = (New-Item -ItemType Directory -Path (Join-Path $tempRoot ('msa-' + [guid]::NewGuid().ToString('N')))).FullName
    try {
        $archive = Join-Path $buildRoot 'dev.zip'
        $snapshot = Join-Path $buildRoot 'dev'
        $serverPack = Join-Path $buildRoot 'server'
        & git -C $repoRoot archive --format=zip "--output=$archive" $revision minecraft .github/workflows/server_build.yml
        if ($LASTEXITCODE -ne 0) { throw 'Could not export the committed dev pack.' }
        & $python.Source -m zipfile -e $archive $snapshot
        if ($LASTEXITCODE -ne 0) { throw 'Could not extract the committed dev pack.' }
        & $python.Source $serverBuilder (Join-Path $snapshot 'minecraft') $serverPack --packwiz $packwizExe --revision $revision
        if ($LASTEXITCODE -ne 0) { throw 'Could not build the Server pack.' }
        Copy-Item -LiteralPath (Join-Path $snapshot '.github') -Destination (Join-Path $serverPack '.github') -Recurse

        Update-RemoteBranches
        & git -C $repoRoot merge-base --is-ancestor refs/remotes/origin/dev $revision
        if ($LASTEXITCODE -ne 0) {
            throw 'The remote dev advanced during sync or could not be verified. The local dev commit is saved. Integrate origin/dev and retry.'
        }
        $serverParent = & git -C $repoRoot rev-parse --verify --quiet refs/remotes/origin/Server
        if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne 1) { throw 'Could not read the Server branch tip.' }
        $parents = @()
        $previousTree = $null
        if ($serverParent) {
            & git -C $repoRoot cat-file -e "${serverParent}:BUILD.txt"
            if ($LASTEXITCODE -ne 0) { throw 'The remote Server branch does not contain a generated pack.' }
            $previousTree = & git -C $repoRoot rev-parse "${serverParent}^{tree}"
            if ($LASTEXITCODE -ne 0) { throw 'Could not read the previous Server tree.' }
            $parents = @('-p', $serverParent)
        }

        # Use a temporary Git index so generating Server never stages files on dev.
        $previousIndex = $env:GIT_INDEX_FILE
        $env:GIT_INDEX_FILE = Join-Path $buildRoot 'server.index'
        try {
            & git -C $serverPack "--git-dir=$gitDir" "--work-tree=$serverPack" add --all --force
            if ($LASTEXITCODE -ne 0) { throw 'Could not stage the generated Server pack.' }
            $serverTree = & git -C $repoRoot write-tree
            if ($LASTEXITCODE -ne 0) { throw 'Could not write the generated Server tree.' }
        } finally {
            $env:GIT_INDEX_FILE = $previousIndex
        }
        $serverCommit = $serverParent
        if ($serverTree -ne $previousTree) {
            $serverCommit = & git -C $repoRoot commit-tree $serverTree @parents -m "Generate server pack from dev $($revision.Substring(0, 12))"
            if ($LASTEXITCODE -ne 0) { throw 'Could not commit the generated Server pack.' }
        }

        Write-Host 'Pushing dev and Server to origin'
        & git -C $repoRoot @pushOptions push --atomic origin "${revision}:refs/heads/dev" "${serverCommit}:refs/heads/Server"
        if ($LASTEXITCODE -ne 0) { throw 'Push failed. The local dev commit is saved. Run the sync again after resolving the Git error above.' }
        $pendingPackResolved = $true
        Write-Host 'Push complete.'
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
