$ErrorActionPreference = 'Stop'

function New-AgentLink($Path, $Target) {
    $existing = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType -eq 'SymbolicLink' -and $existing.ResolvedTarget -eq $Target) { return }
        throw "Refusing to overwrite $Path"
    }
    New-Item -ItemType SymbolicLink -Path $Path -Value $Target
}

$codex = Join-Path $HOME '.codex'
New-Item -ItemType Directory -Path "$codex/skills" -Force | Out-Null

New-AgentLink "$codex/AGENTS.md" (Join-Path $PSScriptRoot 'AGENTS.md')

foreach ($skill in Get-ChildItem "$PSScriptRoot/skills" -Directory) {
    if (Test-Path -LiteralPath "$($skill.FullName)/SKILL.md") {
        New-AgentLink "$codex/skills/$($skill.Name)" $skill.FullName
    }
}
