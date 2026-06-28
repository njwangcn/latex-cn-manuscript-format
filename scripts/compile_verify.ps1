param(
  [Parameter(Mandatory=$true)]
  [string]$TexPath,

  [string]$BuildDir = 'build\format_verify'
)

$tex = Resolve-Path -LiteralPath $TexPath
$paperDir = Split-Path -Parent $tex
$texName = Split-Path -Leaf $tex
$outDir = Join-Path $paperDir $BuildDir

New-Item -ItemType Directory -Force -Path $outDir | Out-Null
Push-Location $paperDir
try {
  xelatex -interaction=nonstopmode -halt-on-error -output-directory=$BuildDir $texName
  xelatex -interaction=nonstopmode -halt-on-error -output-directory=$BuildDir $texName
  $pdf = Join-Path $outDir ([IO.Path]::ChangeExtension($texName, '.pdf'))
  if (-not (Test-Path -LiteralPath $pdf)) {
    throw "PDF was not produced: $pdf"
  }
  Write-Host "PDF: $pdf"
  $pdfinfo = Get-Command pdfinfo -ErrorAction SilentlyContinue
  if ($pdfinfo) {
    & $pdfinfo.Source $pdf | Select-String -Pattern 'Pages|Page size'
  }
  $pdffonts = Get-Command pdffonts -ErrorAction SilentlyContinue
  if ($pdffonts) {
    & $pdffonts.Source $pdf | Select-String -Pattern 'Euclid|Times|SimSun|Noto|Source|Fandol|name'
  }
} finally {
  Pop-Location
}

