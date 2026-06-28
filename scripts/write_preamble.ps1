param(
  [Parameter(Mandatory=$true)]
  [string]$OutputPath
)

$skillRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$template = Join-Path $skillRoot 'templates\manuscript_preamble.tex'
Copy-Item -LiteralPath $template -Destination $OutputPath -Force
Write-Host "Wrote manuscript preamble to $OutputPath"

