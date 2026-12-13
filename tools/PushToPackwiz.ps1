[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string] $SourceRoot,

    [string] $BaseRevision
)

$ErrorActionPreference = 'Stop'
$core = Join-Path $PSScriptRoot 'SyncToPackwiz.ps1'
if (-not (Test-Path -LiteralPath $core -PathType Leaf)) {
    throw "找不到 Packwiz 同步核心脚本：$core"
}

$args = @{
    SourceRoot = $SourceRoot
    PushOnly = $true
}
if ($PSBoundParameters.ContainsKey('BaseRevision')) {
    $args.BaseRevision = $BaseRevision
}
& $core @args
exit $LASTEXITCODE
