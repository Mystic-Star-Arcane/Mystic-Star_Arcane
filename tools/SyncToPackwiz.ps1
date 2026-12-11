[CmdletBinding(DefaultParameterSetName = 'Sync')]
param(
    [Parameter(Mandatory = $true, ParameterSetName = 'Sync')]
    [string] $SourceRoot,

    [Parameter(ParameterSetName = 'Sync')]
    [string] $BaseRevision,

    [Parameter(ParameterSetName = 'Sync')]
    [switch] $PullOnly,

    [Parameter(Mandatory = $true, ParameterSetName = 'Publish')]
    [switch] $PublishOnly
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$packRoot = Join-Path $repoRoot 'minecraft'
if (-not (Test-Path -LiteralPath (Join-Path $packRoot 'pack.toml') -PathType Leaf)) {
    throw "Packwiz project not found: $packRoot"
}
if (-not $PublishOnly -and -not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Game instance directory not found: $SourceRoot"
}
if (-not $PublishOnly -and -not $PullOnly -and -not (Test-Path -LiteralPath (Join-Path $SourceRoot 'mods') -PathType Container)) {
    throw "Expected instance mods directory not found: $SourceRoot"
}

$serverBuilder = Join-Path $PSScriptRoot 'server\build.py'
if (-not $PullOnly -and -not (Test-Path -LiteralPath $serverBuilder -PathType Leaf)) {
    throw "Local server builder not found: $serverBuilder - use -PullOnly to update the game without publishing."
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

function Test-GeneratedPackHashOnly([string[]] $Patch) {
    if (-not $Patch) { return $true }
    $edits = @($Patch | Where-Object { $_ -cmatch '^[+-](?![+-])' })
    return $edits.Count -eq 2 -and $edits[0] -cmatch '^-hash = "[0-9a-f]{64}"$' -and $edits[1] -cmatch '^\+hash = "[0-9a-f]{64}"$'
}

function Clear-GeneratedIndexBackup([string] $Backup) {
    $latest = & git -C $repoRoot rev-parse --verify --quiet refs/stash
    if ($LASTEXITCODE -eq 0 -and $latest -eq $Backup) {
        & git -C $repoRoot stash drop --quiet 'stash@{0}'
        if ($LASTEXITCODE -eq 0) { return }
    }
    Write-Warning "The Packwiz index backup was kept: $Backup"
}

try {
    $syncLock = [IO.File]::Open((Join-Path $gitDir 'sync-to-packwiz.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    throw 'A Packwiz sync is already running.'
}
$generatedBackup = $null
$nextState = $null
try {
    $pending = & git -C $repoRoot status --porcelain
    if ($LASTEXITCODE -ne 0) { throw 'Could not check the Packwiz checkout.' }
    if ($pending -and $PublishOnly) { throw 'PublishOnly uses the committed pack. Commit or set aside changes before publishing.' }
    if ($pending) {
        $unmerged = & git -C $repoRoot ls-files --unmerged
        if ($LASTEXITCODE -ne 0) { throw 'Could not check for Git conflicts.' }
        if ($unmerged) { throw 'Resolve the Git conflicts before syncing.' }

    }

    $baseFile = $null
    if (-not $PublishOnly) {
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

    Write-Host 'Pulling the latest dev changes'
    Update-RemoteBranches
    $remoteDev = & git -C $repoRoot rev-parse --verify refs/remotes/origin/dev
    if ($LASTEXITCODE -ne 0) { throw 'The origin/dev branch was not found.' }
    if (-not $PublishOnly) {
        $base = & git -C $repoRoot rev-parse --verify --end-of-options "${BaseRevision}^{commit}"
        if ($LASTEXITCODE -ne 0) { throw 'Cannot read the instance base commit. Pass -BaseRevision with the correct dev commit.' }
    }
    if ($pending -and -not $PullOnly) {
        $beforePull = & git -C $repoRoot rev-parse HEAD
        if ($LASTEXITCODE -ne 0) { throw 'Could not read the local dev commit.' }
        & git -C $repoRoot merge-base --is-ancestor $beforePull $remoteDev
        if ($LASTEXITCODE -gt 1) { throw 'Could not compare local and remote dev history.' }
        if ($LASTEXITCODE -eq 0 -and $beforePull -ne $remoteDev) {
            # Packwiz regenerates these after merging. Keep a backup so a real
            # conflict can restore both the staged and the unstaged index edits.
            $generated = @('minecraft/index.toml')
            $manifestDiff = @('diff', '--no-ext-diff', '--no-textconv', '--no-color', '--unified=0')
            $manifest = 'minecraft/pack.toml'
            $worktreePatch = & git -C $repoRoot @manifestDiff HEAD -- $manifest
            if ($LASTEXITCODE -ne 0) { throw 'Could not check the working copy of pack.toml.' }
            $stagedPatch = & git -C $repoRoot @manifestDiff --cached HEAD -- $manifest
            if ($LASTEXITCODE -ne 0) { throw 'Could not check the staged pack.toml.' }
            if ((Test-GeneratedPackHashOnly $worktreePatch) -and (Test-GeneratedPackHashOnly $stagedPatch)) {
                $generated += $manifest
            }
            $generatedChanges = & git -C $repoRoot status --porcelain -- @generated
            if ($LASTEXITCODE -ne 0) { throw 'Could not check for generated Packwiz index edits.' }
            if ($generatedChanges) {
                if ($generatedChanges | Where-Object { $_ -cnotmatch '^( M|M |MM) ' }) {
                    throw 'The generated Packwiz files were added or removed. Restore or commit those files before pulling.'
                }
                $backupMessage = 'Packwiz index before pulling dev ' + [guid]::NewGuid().ToString('N')
                & git -C $repoRoot stash push --quiet -m $backupMessage -- @generated
                if ($LASTEXITCODE -ne 0) { throw 'Could not save a backup of the generated Packwiz index.' }
                $generatedBackup = & git -C $repoRoot stash list --format=%H --fixed-strings "--grep=$backupMessage"
                if ($LASTEXITCODE -ne 0 -or -not $generatedBackup) { throw 'Could not locate the Packwiz index backup in git stash.' }
            }
        }
    }
    & git -C $repoRoot merge --ff-only --no-autostash $remoteDev
    if ($LASTEXITCODE -ne 0) {
        if ($generatedBackup) {
            $afterPull = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -eq 0 -and $afterPull -eq $beforePull) {
                # The stash also records other staged files. Restore only the paths
                # we set aside, using the index and worktree snapshots separately.
                & git -C $repoRoot restore "--source=${generatedBackup}^2" --staged -- @generated
                $stagedRestored = $LASTEXITCODE -eq 0
                & git -C $repoRoot restore "--source=$generatedBackup" --worktree -- @generated
                if ($stagedRestored -and $LASTEXITCODE -eq 0) {
                    Clear-GeneratedIndexBackup $generatedBackup
                    $generatedBackup = $null
                }
            }
        }
        throw "Could not fast-forward dev from origin/dev. Resolve the Git error shown above and retry. Nothing was pushed."
    }

    if (-not $PublishOnly) {
        $pulled = $remoteDev
        if (-not $PullOnly) {
            $pulled = & git -C $repoRoot rev-parse HEAD
            if ($LASTEXITCODE -ne 0) { throw 'Could not read the pulled dev commit.' }
        }
        & git -C $repoRoot merge-base --is-ancestor $base $pulled
        if ($LASTEXITCODE -ne 0) { throw 'The instance base is not in the dev history. Supply the dev commit this instance was based on.' }
        $updateGame = Join-Path $PSScriptRoot 'UpdateGameFromDev.py'
        $options = @()
        if ($PullOnly) { $options += '--pull-only' }
        Write-Host "Synchronizing pack files and mods for $SourceRoot"
        & $python.Source $updateGame $repoRoot $SourceRoot $base $pulled --packwiz $packwizExe --state $stateFile --next-state $nextState @options
        if ($LASTEXITCODE -ne 0) { throw 'Could not synchronize the game and dev. No files were committed or pushed.' }
        if ($PullOnly) {
            Save-SyncState $pulled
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
        if ($LASTEXITCODE -eq 1) {
            & git -C $repoRoot commit --only -m 'Sync Mystic Star Arcane pack from the game instance' -- minecraft
            if ($LASTEXITCODE -ne 0) { throw 'Could not commit the Packwiz files.' }
        } elseif ($LASTEXITCODE -ne 0) {
            throw 'Could not check whether the Packwiz files changed.'
        } else {
            Write-Host 'No Packwiz changes to commit.'
        }
        if ($generatedBackup) {
            Clear-GeneratedIndexBackup $generatedBackup
            $generatedBackup = $null
        }
    }

    $revision = & git -C $repoRoot rev-parse HEAD
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the dev commit.' }
    if ($baseFile) { Save-SyncState $revision }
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
        Write-Host 'Push complete.'
    } finally {
        $resolvedBuildRoot = (Resolve-Path -LiteralPath $buildRoot).ProviderPath
        if ($resolvedBuildRoot -eq $buildRoot -and (Split-Path -Parent $resolvedBuildRoot) -eq $tempRoot) {
            Remove-Item -LiteralPath $resolvedBuildRoot -Recurse -Force
        }
    }
} finally {
    if ($nextState -and [IO.File]::Exists($nextState)) { [IO.File]::Delete($nextState) }
    if ($generatedBackup) { Write-Warning "The previous Packwiz index is backed up in git stash: $generatedBackup" }
    $syncLock.Dispose()
}
