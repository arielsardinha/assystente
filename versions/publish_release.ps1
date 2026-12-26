<#
.SYNOPSIS
Atualiza versions\latest.json neste repositório de distribuição a partir do instalador em dist\.

.EXAMPLE
powershell -ExecutionPolicy Bypass -File versions\publish_release.ps1 `
  -Version "1.1.0" `
  -Notes @("Melhorias de desempenho", "Novas opções de voz")
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$')]
    [string]$Version,

    [int]$BuildNumber = 0,

    [string[]]$Notes = @("Melhorias gerais e correções de estabilidade."),

    [string]$InstallerPath = "",

    [string]$ReleasedAt = (Get-Date -Format 'yyyy-MM-dd'),

    [switch]$Mandatory
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifestPath = Join-Path $PSScriptRoot 'latest.json'

if ($BuildNumber -le 0) {
    if (Test-Path $manifestPath) {
        $existing = Get-Content -Path $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($existing.buildNumber -and [int]$existing.buildNumber -gt 0) {
            $BuildNumber = ([int]$existing.buildNumber) + 1
        } else {
            $BuildNumber = 1
        }
    } else {
        $BuildNumber = 1
    }
}

$defaultFileName = "AssystentePessoal-Setup-$Version.exe"
if ([string]::IsNullOrWhiteSpace($InstallerPath)) {
    $InstallerPath = Join-Path $repoRoot "dist\$defaultFileName"
} elseif (-not [System.IO.Path]::IsPathRooted($InstallerPath)) {
    $InstallerPath = Join-Path $repoRoot $InstallerPath
}

if (-not (Test-Path $InstallerPath)) {
    throw "Instalador não encontrado em '$InstallerPath'. Copie o arquivo .exe para dist\ antes de rodar o script."
}

$item = Get-Item -Path $InstallerPath
$fileName = $item.Name
$sizeBytes = [int64]$item.Length
$sha256 = (Get-FileHash -Path $item.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
$downloadUrl = "https://github.com/arielsardinha/assystente/raw/main/dist/$fileName"

$manifest = [ordered]@{
    schemaVersion  = 1
    appName        = "Assystente Pessoal"
    version        = $Version
    buildNumber    = $BuildNumber
    releasedAt     = $ReleasedAt
    mandatory      = [bool]$Mandatory
    releaseNotes   = @($Notes)
    releasePageUrl = "https://github.com/arielsardinha/assystente"
    downloadUrl    = $downloadUrl
    platforms      = [ordered]@{
        windows = [ordered]@{
            downloadUrl = $downloadUrl
            fileName    = $fileName
            sizeBytes   = $sizeBytes
            sha256      = $sha256
        }
    }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$json = ($manifest | ConvertTo-Json -Depth 6) + "`n"
[System.IO.File]::WriteAllText($manifestPath, $json, $utf8NoBom)

Write-Host "Manifesto atualizado para v$Version+$BuildNumber!" -ForegroundColor Green
Write-Host "Arquivo: $fileName ($sizeBytes bytes)" -ForegroundColor Cyan
Write-Host "SHA-256: $sha256" -ForegroundColor Cyan
Write-Host "Próximo passo: git add . && git commit -m `"release: v$Version`" && git push origin main" -ForegroundColor Yellow
