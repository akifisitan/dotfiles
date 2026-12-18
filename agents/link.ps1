$ErrorActionPreference = 'Stop'

function New-AgentLink($Path, $Target) {
    $existing = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType -eq 'SymbolicLink' -and $existing.ResolvedTarget -eq $Target) { return }
        throw "Refusing to overwrite $Path"
    }
    New-Item -ItemType Directory -Path (Split-Path $Path) -Force | Out-Null
    New-Item -ItemType SymbolicLink -Path $Path -Value $Target
}

$codex = Join-Path $HOME '.codex'
$gemini = Join-Path $HOME '.gemini/config'

New-AgentLink "$codex/AGENTS.md" (Join-Path $PSScriptRoot 'AGENTS.md')

# Codex and agy both read skills from ~/.agents/skills (agy via skills.json).
New-AgentLink (Join-Path $HOME '.agents/skills') (Join-Path $PSScriptRoot 'skills')
New-AgentLink "$gemini/skills.json" (Join-Path $PSScriptRoot 'gemini/skills.json')
