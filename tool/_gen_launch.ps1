Add-Type -AssemblyName System.Drawing
$root = (Get-Location).ProviderPath
$src = [System.Drawing.Image]::FromFile([System.IO.Path]::Combine($root, 'assets\images\wefaq\wefaq-mark-color.png'))
$size = 320
$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$g.Clear([System.Drawing.Color]::Transparent)
$inner = [int][math]::Round($size * 0.86)
$off = [int][math]::Floor(($size - $inner) / 2)
$g.DrawImage($src, $off, $off, $inner, $inner)
$g.Dispose()
$stream = New-Object System.IO.MemoryStream
$bmp.Save($stream, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
$dir = [System.IO.Path]::Combine($root, 'android\app\src\main\res\drawable-nodpi')
[System.IO.Directory]::CreateDirectory($dir) | Out-Null
[System.IO.File]::WriteAllBytes([System.IO.Path]::Combine($dir, 'launch_logo.png'), $stream.ToArray())
$stream.Dispose()
$src.Dispose()
Write-Output 'launch logo written'
