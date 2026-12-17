param(
    [switch]$Clean
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Examples = Get-ChildItem -Path (Join-Path $Root 'examples') -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName 'main.tex') } |
    Sort-Object Name

foreach ($dir in $Examples) {
    Write-Host "==> $($dir.Name)"
    Push-Location $dir.FullName
    try {
        if ($Clean) {
            latexmk -C
        } else {
            latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
        }
        if ($LASTEXITCODE -ne 0) {
            throw "Erro compilando $($dir.Name) (codigo $LASTEXITCODE)"
        }
    } finally {
        Pop-Location
    }
}
