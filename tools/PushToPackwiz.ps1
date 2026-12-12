[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string] $SourceRoot,

    [string] $BaseRevision
)

$ErrorActionPreference = 'Stop'
$core = Join-Path $PSScriptRoot 'SyncToPackwiz.ps1'
if (-not (Test-Path -LiteralPath $core -PathType Leaf)) {
    throw "Packwiz sync core not found: $core"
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
