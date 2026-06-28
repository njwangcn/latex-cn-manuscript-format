$fonts = @(
  @{Name='Times New Roman'; Path='C:\Windows\Fonts\times.ttf'},
  @{Name='SimSun'; Path='C:\Windows\Fonts\simsun.ttc'},
  @{Name='Euclid Math One'; Path='C:\Windows\Fonts\eumat1.ttf'}
)

foreach ($font in $fonts) {
  $exists = Test-Path -LiteralPath $font.Path
  [PSCustomObject]@{
    Font = $font.Name
    Exists = $exists
    Path = $font.Path
  }
}

