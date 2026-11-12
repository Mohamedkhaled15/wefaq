Add-Type -AssemblyName System.Drawing

$root = (Get-Location).ProviderPath
$srcPath = [System.IO.Path]::Combine($root, 'assets\images\wefaq\wefaq-mark-color.png')
$src = [System.Drawing.Image]::FromFile($srcPath)

function New-Icon([int]$size, [string]$relativePath) {
  $bmp = New-Object System.Drawing.Bitmap($size, $size)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $g.Clear([System.Drawing.ColorTranslator]::FromHtml('#FBF7F4'))
  $inner = [int][math]::Round($size * 0.76)
  $off = [int][math]::Floor(($size - $inner) / 2)
  $g.DrawImage($src, $off, $off, $inner, $inner)
  $g.Dispose()

  $stream = New-Object System.IO.MemoryStream
  $bmp.Save($stream, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()

  $target = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($root, $relativePath))
  [System.IO.File]::WriteAllBytes($target, $stream.ToArray())
  $stream.Dispose()
  Write-Output ("  {0} -> {1} bytes" -f $relativePath, (Get-Item $target).Length)
}

New-Icon 48 'android\app\src\main\res\mipmap-mdpi\ic_launcher.png'
New-Icon 72 'android\app\src\main\res\mipmap-hdpi\ic_launcher.png'
New-Icon 96 'android\app\src\main\res\mipmap-xhdpi\ic_launcher.png'
New-Icon 144 'android\app\src\main\res\mipmap-xxhdpi\ic_launcher.png'
New-Icon 192 'android\app\src\main\res\mipmap-xxxhdpi\ic_launcher.png'

Get-ChildItem 'ios\Runner\Assets.xcassets\AppIcon.appiconset' -Filter '*.png' | ForEach-Object {
  if ($_.Name -match '^Icon-App-([0-9.]+)x\1@([0-9]+)x\.png$') {
    $size = [int][math]::Round([double]$matches[1] * [int]$matches[2])
    New-Icon $size ([System.IO.Path]::Combine('ios\Runner\Assets.xcassets\AppIcon.appiconset', $_.Name))
  }
}

$src.Dispose()
Write-Output 'icons generated'
