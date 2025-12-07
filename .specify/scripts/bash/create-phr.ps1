param(
    [string]$Title,
    [string]$Stage,
    [string]$Feature,
    [switch]$Json
)

if (-not $Title) {
    Write-Error "Error: --title is required"
    exit 1
}

if (-not $Stage) {
    Write-Error "Error: --stage is required"
    exit 1
}

$RepoRoot = git rev-parse --show-toplevel 2>$null
if (-not $RepoRoot) {
    $RepoRoot = Get-Location
}

$TemplatePath = ""
if (Test-Path "$RepoRoot/.specify/templates/phr-template.prompt.md") {
    $TemplatePath = "$RepoRoot/.specify/templates/phr-template.prompt.md"
}
elseif (Test-Path "$RepoRoot/templates/phr-template.prompt.md") {
    $TemplatePath = "$RepoRoot/templates/phr-template.prompt.md"
}
else {
    Write-Error "Error: PHR template not found at .specify/templates/ or templates/"
    exit 1
}

$PromptsDir = ""
$Context = ""
$ValidStages = @()

switch ($Stage) {
    "constitution" {
        $PromptsDir = "$RepoRoot/history/prompts/constitution"
        $ValidStages = @("constitution")
        $Context = "constitution"
    }
    "spec" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "plan" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "tasks" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "red" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "green" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "refactor" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "explainer" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "misc" {
        # ... (omitted for brevity, as we are only dealing with constitution stage)
    }
    "general" {
        $PromptsDir = "$RepoRoot/history/prompts/general"
        $ValidStages = @("general")
        $Context = "general"
    }
    default {
        Write-Error "Error: Unknown stage '$Stage'"
        exit 1
    }
}

if (-not ($ValidStages -contains $Stage)) {
    Write-Error "Error: Invalid stage '$Stage' for $($Context) context"
    Write-Error "Valid stages for $($Context): $($ValidStages -join ', ')"
    exit 1
}

if (-not (Test-Path $PromptsDir)) {
    New-Item -ItemType Directory -Path $PromptsDir -Force
}

function Slugify([string]$text) {
    $text = $text.ToLower()
    $text = $text -replace '[^a-z0-9]', '-'
    $text = $text -replace '-+', '-'
    $text = $text.Trim('-')
    return $text
}

$max_id = 0
Get-ChildItem -Path "$PromptsDir" -Filter "*-*.prompt.md" | ForEach-Object {
    $num = $_.Name.Split('-')[0]
    if ($num -match '^[0-9]{4}$') {
        $value = [int]$num
        if ($value -gt $max_id) {
            $max_id = $value
        }
    }
}
$PhrId = "{0:D4}" -f ($max_id + 1)

$TitleSlug = Slugify $Title
$StageSlug = Slugify $Stage

$OutFile = "$PromptsDir/${PhrId}-${TitleSlug}.${StageSlug}.prompt.md"

Copy-Item -Path $TemplatePath -Destination $OutFile

if ($Json) {
    $feature_out = "none"
    if($Feature){
        $feature_out = $Feature
    }
    $output = @{
        id = $PhrId
        path = $OutFile
        context = $Context
        stage = $Stage
        feature = $feature_out
        template = (Split-Path $TemplatePath -Leaf)
    }
    $output | ConvertTo-Json -Compress
}
else {
    Write-Output "✅ PHR template copied → $OutFile"
    Write-Output "Note: AI agent should now fill in {{PLACEHOLDERS}}"
}
