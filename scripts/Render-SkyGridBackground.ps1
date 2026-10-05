function New-SkyGridBackground {
    param([string]$Master,[string]$Destination,[int]$Width,[int]$Height,[string]$Role='Server',[switch]$LockScreen)
    Add-Type -AssemblyName System.Drawing
    $image=[Drawing.Image]::FromFile($Master)
    $bitmap=New-Object Drawing.Bitmap($Width,$Height)
    $graphics=[Drawing.Graphics]::FromImage($bitmap)
    try {
        $graphics.InterpolationMode=[Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $graphics.SmoothingMode=[Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $scale=[math]::Max($Width/[double]$image.Width,$Height/[double]$image.Height)
        $graphics.DrawImage($image,0,0,[int]($image.Width*$scale),[int]($image.Height*$scale))
        if(-not $LockScreen){
            $widgetScale=[math]::Min(1.0,($Height-100)/420.0)
            $margin=24; $padding=12
            $panelWidth=[int](200*$widgetScale+2*$padding)
            $panelHeight=[int](396*$widgetScale+2*$padding)
            $panelX=$Width-$margin-$panelWidth; $panelY=44
            $brush=New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(145,3,12,22))
            $pen=New-Object Drawing.Pen([Drawing.Color]::FromArgb(200,25,159,219),1.2)
            $graphics.FillRectangle($brush,$panelX,$panelY,$panelWidth,$panelHeight)
            $graphics.DrawRectangle($pen,$panelX,$panelY,$panelWidth,$panelHeight)
            $font=New-Object Drawing.Font('Segoe UI',10,[Drawing.FontStyle]::Regular)
            $textBrush=New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(170,196,218,231))
            $label=switch($Role){'Admin'{'ADMINISTRATIVE ACCESS'} 'User'{'CONNECTED WORKSPACE'} default{'SERVER INFRASTRUCTURE'}}
            $graphics.DrawString($label,$font,$textBrush,[single](69*$scale),[single](205*$Height/1080.0))
            $brush.Dispose();$pen.Dispose();$font.Dispose();$textBrush.Dispose()
        }
        $bitmap.Save($Destination,[Drawing.Imaging.ImageFormat]::Png)
    } finally {$graphics.Dispose();$bitmap.Dispose();$image.Dispose()}
}
