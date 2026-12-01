param(
    [Parameter(Mandatory = $true)]
    [string] $SourceRoot
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$packRoot = Join-Path $repoRoot 'minecraft'
$syncDirs = @('agents', 'config', 'fontfiles', 'groovy', 'resourcepacks', 'resources', 'scripts')
$runtimeConfig = @('cleanroom_load_timings.dat', 'customloadingscreen_timings.nbt', 'stellarcore_*_cache_*.dat', 'tconstruct_oredictcache.dat')

if (-not (Test-Path -LiteralPath (Join-Path $packRoot 'pack.toml') -PathType Leaf)) {
    throw "Packwiz project not found: $packRoot"
}
foreach ($name in $syncDirs) {
    $directory = Join-Path $SourceRoot $name
    if (-not (Test-Path -LiteralPath $directory -PathType Container)) {
        throw "Expected instance directory not found: $directory"
    }
}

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

try {
    $syncLock = [IO.File]::Open((Join-Path $gitDir 'sync-to-packwiz.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    throw 'A Packwiz sync is already running.'
}
try {
    Write-Host '[1/3] Syncing the game instance to Packwiz'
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

    Write-Host '[2/3] Refreshing the Packwiz index and committing the pack'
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

    Write-Host '[3/3] Pushing dev to origin'
    & git -C $repoRoot @pushOptions push origin HEAD:refs/heads/dev
    if ($LASTEXITCODE -ne 0) { throw 'Push failed. The local commit is saved. Run the sync again after resolving the Git error above.' }
    Write-Host 'Push complete. GitHub Actions builds the client and publishes Server when pack files change.'
} finally {
    $syncLock.Dispose()
}
