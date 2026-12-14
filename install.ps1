# Installs the "orchestrate" skill and the "explorer" and "coder" agents globally in ~/.claude
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$claude = Join-Path $HOME '.claude'

$files = @(
    @{ Src = 'skills\orchestrate\SKILL.md'; Dest = 'skills\orchestrate\SKILL.md' },
    @{ Src = 'agents\explorer.md';          Dest = 'agents\explorer.md' },
    @{ Src = 'agents\coder.md';             Dest = 'agents\coder.md' }
)

foreach ($f in $files) {
    $p = Join-Path $src $f.Src
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { throw "Missing source file: $p" }
}

New-Item -ItemType Directory -Force (Join-Path $claude 'skills\orchestrate') | Out-Null
New-Item -ItemType Directory -Force (Join-Path $claude 'agents') | Out-Null

foreach ($f in $files) {
    $from = Join-Path $src $f.Src
    $to = Join-Path $claude $f.Dest
    if (Test-Path -LiteralPath $to -PathType Leaf) {
        $a = (Get-FileHash -LiteralPath $from).Hash
        $b = (Get-FileHash -LiteralPath $to).Hash
        if ($a -ne $b) {
            Copy-Item -LiteralPath $to -Destination "$to.bak" -Force
            Write-Host "Backed up existing file to $to.bak"
        }
    }
    Copy-Item -LiteralPath $from -Destination $to -Force
}

# Migration from the old Spanish names
$oldSkill = Join-Path $claude 'skills\orquestar'
if (Test-Path -LiteralPath $oldSkill) {
    Remove-Item -LiteralPath $oldSkill -Recurse -Force
    Write-Host "Removed old skill: $oldSkill"
}
$oldAgent = Join-Path $claude 'agents\programador.md'
if (Test-Path -LiteralPath $oldAgent) {
    Remove-Item -LiteralPath $oldAgent -Force
    Write-Host "Removed old agent: $oldAgent"
}

Write-Host "Installed in $claude : skill 'orchestrate', agents 'explorer' (Haiku) and 'coder' (Sonnet)."
Write-Host "Restart Claude Code so it loads them."
