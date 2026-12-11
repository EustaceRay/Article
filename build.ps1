param([switch]$Clean)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) {
        throw 'latexmk is not installed or not on PATH. Install TeX Live or MiKTeX.'
    }
    if ($Clean) {
        & latexmk -C main.tex
        if ($LASTEXITCODE -ne 0) { throw "Cleanup failed: $LASTEXITCODE" }
        Remove-Item article.pdf -ErrorAction SilentlyContinue
    } else {
        & latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode main.tex
        if ($LASTEXITCODE -ne 0) { throw "Build failed: $LASTEXITCODE" }
        Copy-Item main.pdf article.pdf -Force
        Write-Host 'PDF ready: article.pdf'
    }
} finally { Pop-Location }
