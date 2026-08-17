[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Payload,

    [string]$ProjectRoot = (Get-Location).Path,

    [ValidateSet('json', 'text')]
    [string]$Format = 'json',

    [switch]$InspectNeocortexState,

    [ValidateSet('unknown', 'allow', 'deny')]
    [string]$StatePolicy = 'unknown'
)

$ErrorActionPreference = 'Stop'
$warnings = [System.Collections.Generic.List[string]]::new()
$facts = [ordered]@{}
$suggestedPayload = $null

function Add-Warning([string]$Message) {
    if (-not $warnings.Contains($Message)) {
        $warnings.Add($Message)
    }
}

function Resolve-ProjectPath([string]$Target) {
    if ([string]::IsNullOrWhiteSpace($Target)) { return $null }
    $candidate = $Target.Trim().Trim('"').Trim("'")
    if ($candidate.StartsWith('@')) { $candidate = $candidate.Substring(1) }
    if ([System.IO.Path]::IsPathRooted($candidate)) { return $candidate }
    return [System.IO.Path]::GetFullPath((Join-Path $ProjectRoot $candidate))
}

$ProjectRoot = [System.IO.Path]::GetFullPath($ProjectRoot)
$facts.projectRoot = $ProjectRoot
$payloadBytes = [System.Text.Encoding]::UTF8.GetBytes($Payload)
$payloadHash = [System.Security.Cryptography.SHA256]::Create()
try {
    $facts.payloadLength = $Payload.Length
    $facts.payloadSha256 = ([System.BitConverter]::ToString($payloadHash.ComputeHash($payloadBytes))).Replace('-', '').ToLowerInvariant()
} finally {
    $payloadHash.Dispose()
}

$gitRoot = $null
try {
    $gitRootOutput = & git -C $ProjectRoot rev-parse --show-toplevel 2>$null
    if ($LASTEXITCODE -eq 0 -and $gitRootOutput) {
        $gitRoot = [System.IO.Path]::GetFullPath(($gitRootOutput | Select-Object -First 1).Trim())
    }
} catch {}

$facts.gitRoot = $gitRoot
if (-not $gitRoot) {
    Add-Warning 'The selected project root is not inside a Git worktree.'
} elseif ($gitRoot -ne $ProjectRoot) {
    Add-Warning 'ProjectRoot is not the Git top-level directory; Neocortex state and discovery may resolve against the wrong root.'
}

$trimmed = $Payload.Trim()
$match = [regex]::Match($trimmed, '^(?<command>\*[A-Za-z0-9-]+|@epic-[A-Za-z0-9._-]+)(?:\s+(?<args>[\s\S]*))?$')
if (-not $match.Success) {
    Add-Warning 'Payload does not begin with one recognizable Neocortex trigger.'
    $command = $null
    $arguments = $null
} else {
    $command = $match.Groups['command'].Value.ToLowerInvariant()
    $arguments = $match.Groups['args'].Value.Trim()
}

$facts.command = $command
$facts.arguments = $arguments

if ($arguments -and $arguments -match '(^|\s)\*[A-Za-z][A-Za-z0-9-]*(?=\s|$)') {
    Add-Warning 'Payload contains more than one * trigger. Select one primary public command unless the current server explicitly documents compound-command grammar.'
}

$target = $arguments
$markdownMatch = if ($arguments) { [regex]::Match($arguments, '^\[[^\]]+\]\((?<path>[^)]+)\)$') } else { $null }
if ($markdownMatch -and $markdownMatch.Success) {
    $target = $markdownMatch.Groups['path'].Value.Trim()
    Add-Warning 'The target is a Markdown link. Neocortex path targets should use a canonical @path or documented ID.'
}

switch ($command) {
    '*menu' {
        if ($arguments) { Add-Warning '*menu takes no arguments in the observed portal contract.' }
    }
    '*status' {
        if ($arguments) { Add-Warning '*status takes no arguments in the observed portal contract.' }
    }
    '*commit' {
        if ($arguments) { Add-Warning '*commit takes no arguments in the observed portal contract.' }
        Add-Warning '*commit includes push in the observed portal contract; confirm remote-mutation authority and preserve unrelated WIP.'
    }
    '*arch-plan' {
        if (-not $arguments) { Add-Warning '*arch-plan requires a detailed project or legacy-system description.' }
    }
    '*create-epic' {
        if (-not $arguments) { Add-Warning '*create-epic requires a user-story briefing or an architecture-referenced objective.' }
    }
    '*yolo' {
        if (-not $arguments) {
            Add-Warning '*yolo is missing an epic or story file target.'
        } elseif ($target -notmatch '^(?:@)?[^\s]+\.md$') {
            Add-Warning '*yolo target is not a canonical epic or story Markdown file.'
        }
        if ($target -match '^(?:@)?(?<path>[^\s]+\.md)$') {
            $canonical = '@' + $Matches['path'].TrimStart('@')
            $suggestedPayload = "*yolo $canonical"
        }
    }
    '*yoloop' {
        if (-not $arguments) {
            Add-Warning '*yoloop is missing an epic directory, epic file, or epic ID.'
        } else {
            $isDirectory = $target -match '^(?:@)?docs[/\\]epics[/\\]$'
            $isEpicFile = $target -match '^(?:@)?docs[/\\]epics[/\\][^\s]+\.md$'
            $isEpicId = $target -match '^(?:epic-)?[A-Za-z0-9][A-Za-z0-9._-]*$'
            if (-not ($isDirectory -or $isEpicFile -or $isEpicId)) {
                Add-Warning '*yoloop target is not one of the verified canonical target forms.'
            }
            if ($target -match '^(?:@)?docs[/\\]epics$') {
                Add-Warning 'The epic directory target is missing its trailing slash.'
                $suggestedPayload = '*yoloop @docs/epics/'
            } elseif ($isDirectory -or $isEpicFile) {
                $canonicalPath = $target.TrimStart('@').Replace('\', '/')
                $suggestedPayload = "*yoloop @$canonicalPath"
            } elseif ($isEpicId) {
                $suggestedPayload = "*yoloop $target"
            }
        }
    }
    '*refactor' {
        if (-not $arguments) {
            Add-Warning '*refactor is missing an epic target.'
        } elseif ($target -match '\.story\.md$') {
            Add-Warning 'The public *refactor command is epic-scoped; a story target is unsafe.'
        }
        if ($target -match '^(?:@)?docs[/\\]epics[/\\][^\s]+\.md$') {
            $canonicalPath = $target.TrimStart('@').Replace('\', '/')
            $suggestedPayload = "*refactor @$canonicalPath"
        }
    }
    '*solyd-system' {
        $supportedModes = @('plan', 'passive', 'monitor', 'harden', 'report', 'retest', 'validate-safe')
        if (-not $arguments) {
            Add-Warning '*solyd-system requires an explicit supported mode.'
        } elseif ($arguments -notin $supportedModes) {
            Add-Warning '*solyd-system mode is not one of the observed supported modes: plan, passive, monitor, harden, report, retest, validate-safe.'
        }
    }
}

if ($target -and $target -match '^(?:@)?(?:docs[/\\])') {
    try {
        $resolvedTarget = Resolve-ProjectPath $target
        $facts.resolvedTarget = $resolvedTarget
        $rootPrefix = $ProjectRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
        $isOutsideRoot = -not ($resolvedTarget.Equals($ProjectRoot, [System.StringComparison]::OrdinalIgnoreCase) -or $resolvedTarget.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase))
        if ($isOutsideRoot) {
            $facts.targetInsideProjectRoot = $false
            $suggestedPayload = $null
            Add-Warning 'The explicit filesystem target escapes ProjectRoot and was not inspected.'
        } else {
            $facts.targetInsideProjectRoot = $true
            $facts.targetExists = Test-Path -LiteralPath $resolvedTarget
            if (-not $facts.targetExists) {
                Add-Warning 'The explicit filesystem target does not exist under ProjectRoot.'
            }
        }
    } catch {
        Add-Warning 'The explicit filesystem target could not be resolved safely.'
    }
}

if ($gitRoot) {
    try {
        $branch = (& git -C $gitRoot branch --show-current 2>$null | Select-Object -First 1).Trim()
        $facts.currentBranch = $branch
        $statusLines = @(& git -C $gitRoot status --short 2>$null)
        $facts.dirtyEntryCount = $statusLines.Count
        if ($statusLines.Count -gt 0) {
            Add-Warning "The worktree has $($statusLines.Count) changed or untracked entries; preserve unrelated WIP."
        }

        & git -C $gitRoot show-ref --verify --quiet refs/heads/main
        $hasMain = $LASTEXITCODE -eq 0
        $facts.localMainExists = $hasMain
        if ($hasMain -and $branch -and $branch -ne 'main') {
            & git -C $gitRoot merge-base HEAD main *> $null
            $hasMergeBase = $LASTEXITCODE -eq 0
            $facts.hasMergeBaseWithMain = $hasMergeBase
            if (-not $hasMergeBase) {
                Add-Warning 'Current branch and local main have no merge base; do not force branch setup or sync.'
            }
        }
    } catch {
        Add-Warning 'Some read-only Git facts could not be collected.'
    }
}

$facts.statePolicy = $StatePolicy
$facts.stateInspectionRequested = [bool]$InspectNeocortexState
$facts.stateInspectionPerformed = $false
if ($InspectNeocortexState -and $StatePolicy -eq 'deny') {
    Add-Warning 'POLICY_STATE_CONFLICT: project policy denies local Neocortex state inspection; state was not read.'
} elseif ($InspectNeocortexState -and $StatePolicy -eq 'unknown') {
    Add-Warning 'State inspection was requested without an explicit allow policy; state was not read.'
} elseif ($InspectNeocortexState -and $StatePolicy -eq 'allow') {
    $statePath = Join-Path $ProjectRoot '.neocortex\state.json'
    $facts.statePath = $statePath
    $facts.stateExists = Test-Path -LiteralPath $statePath -PathType Leaf
    if ($facts.stateExists) {
        try {
            $state = Get-Content -Raw -LiteralPath $statePath | ConvertFrom-Json
            $facts.stateInspectionPerformed = $true
            $facts.stateJsonValid = $true
            $facts.schemaVersion = $state.schema_version
            if ($state.stories -and $state.stories.PSObject) {
                $storyProperties = @($state.stories.PSObject.Properties)
                $facts.storyCount = $storyProperties.Count
                $blockedWithoutAnchor = @($storyProperties | Where-Object {
                    $_.Value.status -eq 'blocked' -and [string]::IsNullOrWhiteSpace([string]$_.Value.last_step)
                }).Count
                $facts.blockedStoriesWithoutLastStep = $blockedWithoutAnchor
                if ($blockedWithoutAnchor -gt 0) {
                    Add-Warning "$blockedWithoutAnchor blocked story record(s) have no last_step resume anchor."
                }
            }
        } catch {
            $facts.stateInspectionPerformed = $true
            $facts.stateJsonValid = $false
            Add-Warning '.neocortex/state.json is not valid JSON; do not repair or overwrite it without a verified recovery path.'
        }
    }
}

$result = [ordered]@{
    ok = ($warnings.Count -eq 0)
    warnings = @($warnings)
    facts = $facts
    suggestedCanonicalPayload = $suggestedPayload
    mutationPerformed = $false
    neocortexInvoked = $false
}

if ($Format -eq 'json') {
    $result | ConvertTo-Json -Depth 8
} else {
    "ok: $($result.ok)"
    foreach ($warning in $warnings) { "warning: $warning" }
    "suggestedCanonicalPayload: $suggestedPayload"
    'mutationPerformed: false'
    'neocortexInvoked: false'
}
