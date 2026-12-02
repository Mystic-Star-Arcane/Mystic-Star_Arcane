[CmdletBinding(DefaultParameterSetName = 'Sync')]
param(
    [Parameter(Mandatory = $true, ParameterSetName = 'Sync')]
    [string] $SourceRoot,

    [Parameter(ParameterSetName = 'Sync')]
    [string] $BaseRevision,

    [Parameter(Mandatory = $true, ParameterSetName = 'Publish')]
    [switch] $PublishOnly
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$packRoot = Join-Path $repoRoot 'minecraft'
$syncDirs = @('agents', 'config', 'fontfiles', 'groovy', 'resourcepacks', 'resources', 'scripts')
$runtimeConfig = @('cleanroom_load_timings.dat', 'customloadingscreen_timings.nbt', 'stellarcore_*_cache_*.dat', 'tconstruct_oredictcache.dat')

if (-not (Test-Path -LiteralPath (Join-Path $packRoot 'pack.toml') -PathType Leaf)) {
    throw "Packwiz project not found: $packRoot"
}
if (-not $PublishOnly) {
    foreach ($name in $syncDirs) {
        $directory = Join-Path $SourceRoot $name
        if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
            throw "Expected instance directory not found: $directory"
        }
    }
}

$serverBuilder = Join-Path $PSScriptRoot 'server\build.py'
if (-not (Test-Path -LiteralPath $serverBuilder -PathType Leaf)) {
    throw "Local server builder not found: $serverBuilder"
}
$python = Get-Command python.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $python) { throw 'Python 3.11 or newer is required to build the server pack.' }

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

function Update-RemoteBranches {
    & git -C $repoRoot @pushOptions fetch --no-tags --prune origin
    if ($LASTEXITCODE -ne 0) { throw 'Could not fetch origin. Check the network or Git proxy and retry.' }
}

try {
    $syncLock = [IO.File]::Open((Join-Path $gitDir 'sync-to-packwiz.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    throw 'A Packwiz sync is already running.'
}
try {
    $pending = & git -C $repoRoot status --porcelain
    if ($LASTEXITCODE -ne 0) { throw 'Could not check the Packwiz checkout.' }
    if ($pending) { throw "The Packwiz checkout has uncommitted changes: $repoRoot. Commit or set them aside before syncing." }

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
        $initializeBase = [bool] $BaseRevision
        if (-not $BaseRevision -and (Test-Path -LiteralPath $baseFile -PathType Leaf)) {
            $BaseRevision = [IO.File]::ReadAllText($baseFile).Trim()
        }
        if (-not $BaseRevision) {
            throw 'This instance has no sync base. See README.md and set -BaseRevision to the dev commit this instance was based on.'
        }
        $base = & git -C $repoRoot rev-parse --verify --end-of-options "${BaseRevision}^{commit}"
        if ($LASTEXITCODE -ne 0) { throw 'Cannot read the instance base commit. Check the sync base or pass -BaseRevision with the correct dev commit.' }
        if ($initializeBase) { [IO.File]::WriteAllText($baseFile, "$base`n", [Text.Encoding]::ASCII) }
    }

    Write-Host 'Pulling the latest dev changes'
    Update-RemoteBranches
    $remoteDev = & git -C $repoRoot rev-parse --verify refs/remotes/origin/dev
    if ($LASTEXITCODE -ne 0) { throw 'The origin/dev branch was not found.' }
    & git -C $repoRoot merge --ff-only $remoteDev
    if ($LASTEXITCODE -ne 0) { throw "Could not fast-forward dev from origin/dev. Integrate the remote changes in $repoRoot and retry." }

    if (-not $PublishOnly) {
        $pulled = & git -C $repoRoot rev-parse HEAD
        if ($LASTEXITCODE -ne 0) { throw 'Could not read the pulled dev commit.' }
        $updateGame = Join-Path $PSScriptRoot 'UpdateGameFromDev.py'
        & $python.Source $updateGame $repoRoot $SourceRoot $base $pulled --dirs @syncDirs --exclude-config @runtimeConfig
        if ($LASTEXITCODE -ne 0) { throw 'Could not update the game instance from dev. No files were committed or pushed by this sync.' }

        Write-Host 'Syncing the game instance to Packwiz'
        Write-Host "Source: $SourceRoot"
        Write-Host "Target: $packRoot"
        foreach ($name in $syncDirs) {
            $from = Join-Path $SourceRoot $name
            $to = Join-Path $packRoot $name
            $copyOptions = @('/E', '/COPY:DAT', '/DCOPY:DAT', '/XJ', '/R:1', '/W:1', '/NP', '/NFL', '/NDL', '/NJH', '/NJS')
            if ($name -eq 'config') { $copyOptions += @('/XF') + $runtimeConfig }
            Write-Host "  $name"
            & robocopy.exe $from $to @copyOptions
            if ($LASTEXITCODE -ge 8) { throw "Copy failed for '$name' (robocopy exit code $LASTEXITCODE)." }
        }
        $icon = Join-Path $SourceRoot 'icon.png'
        if (Test-Path -LiteralPath $icon -PathType Leaf) {
            Copy-Item -LiteralPath $icon -Destination (Join-Path $packRoot 'icon.png') -Force
        }

        Write-Host 'Refreshing the Packwiz index and committing the pack'
        Push-Location -LiteralPath $packRoot
        try {
            & $packwizExe refresh
            if ($LASTEXITCODE -ne 0) { throw "Packwiz refresh failed (exit code $LASTEXITCODE)." }
        } finally {
            Pop-Location
        }
        & git -C $repoRoot add -A -- minecraft
        if ($LASTEXITCODE -ne 0) { throw 'Could not stage the Packwiz files.' }
        & git -C $repoRoot diff --cached --quiet -- minecraft
        if ($LASTEXITCODE -eq 1) {
            & git -C $repoRoot commit --only -m 'Sync Mystic Star Arcane pack from the game instance' -- minecraft
            if ($LASTEXITCODE -ne 0) { throw 'Could not commit the Packwiz files.' }
        } elseif ($LASTEXITCODE -ne 0) {
            throw 'Could not check whether the Packwiz files changed.'
        } else {
            Write-Host 'No Packwiz changes to commit.'
        }
    }

    $revision = & git -C $repoRoot rev-parse HEAD
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the dev commit.' }
    if ($baseFile) { [IO.File]::WriteAllText($baseFile, "$revision`n", [Text.Encoding]::ASCII) }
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
    $syncLock.Dispose()
}
