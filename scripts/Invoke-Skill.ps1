<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-conversational-ai-chat-ux.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-conversational-ai-chat-ux'
)

$ErrorActionPreference = 'Stop'
$SkillId = '294'
$SkillSlug = 'uxd-conversational-ai-chat-ux'
$RepoUrl = 'https://github.com/vbc-official/uxd-conversational-ai-chat-ux.git'

$RequiredInputs = @(
    @{ Field = 'AI Capabilities'; Detail = 'Text streaming, code blocks, structured cards/tables, file uploads, or multi-step tool/agent execution.' },
    @{ Field = 'Trust & Citation Needs'; Detail = 'Whether responses cite documents, web URLs, or database rows requiring verification.' },
    @{ Field = 'Context & Memory Scope'; Detail = 'Single-turn Q&A vs. persistent multi-thread workspace with attachments.' },
    @{ Field = 'Latency & Failure Modes'; Detail = 'Expected time-to-first-token, tool execution delays, rate limits, and partial stream drops.' }
)
$Checklist = @(
    'Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer).',
    'Streaming state machine (Idle -> Thinking -> Streaming -> Stopped/Interrupted/Complete).',
    'Smart auto-scroll and keyboard composer interaction rules.',
    'Citation pill, code-block copy, and mobile-accessible message action bar specs.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls'
            Category = 'UI/UX & Design Systems'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
