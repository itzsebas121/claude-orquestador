# Instala la skill "orquestar" y los agentes "explorer" y "programador" globalmente en ~/.claude
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$claude = Join-Path $HOME '.claude'

New-Item -ItemType Directory -Force (Join-Path $claude 'skills\orquestar') | Out-Null
New-Item -ItemType Directory -Force (Join-Path $claude 'agents') | Out-Null

Copy-Item (Join-Path $src 'skills\orquestar\SKILL.md') (Join-Path $claude 'skills\orquestar\SKILL.md') -Force
Copy-Item (Join-Path $src 'agents\explorer.md') (Join-Path $claude 'agents\explorer.md') -Force
Copy-Item (Join-Path $src 'agents\programador.md') (Join-Path $claude 'agents\programador.md') -Force

Write-Host "Instalado en $claude : skill 'orquestar', agentes 'explorer' (Haiku) y 'programador' (Sonnet)."
Write-Host "Reinicia Claude Code para que los cargue."
