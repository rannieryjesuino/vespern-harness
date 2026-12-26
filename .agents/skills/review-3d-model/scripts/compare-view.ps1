#requires -Version 7.4
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string] $Reference,
    [Parameter(Mandatory)][string] $Render,
    [Parameter(Mandatory)][string] $Output,
    [double] $Scale = 1,
    [int] $OffsetX = 0,
    [int] $OffsetY = 0,
    [string] $Landmarks
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if (-not $IsWindows) { throw 'This comparison tool uses System.Drawing on Windows.' }
if (-not [double]::IsFinite($Scale) -or $Scale -le 0) { throw 'Use a positive, finite scale.' }
if (Test-Path -LiteralPath $Output) { throw 'Choose a new output folder.' }
Add-Type -AssemblyName System.Drawing

function Read-Coordinate([string] $Value, [int] $Limit) {
    if ($Value -notmatch '^[0-9]+$' -or [int]$Value -ge $Limit) {
        throw "Coordinate '$Value' is outside the image (0 to $($Limit - 1))."
    }
    [int]$Value
}

function New-Panel($Image, $Rect) {
    $panel = [Drawing.Bitmap]::new($w, $h)
    $g = [Drawing.Graphics]::FromImage($panel)
    $attributes = [Drawing.Imaging.ImageAttributes]::new()
    try {
        $g.Clear([Drawing.Color]::Silver)
        # The physical resolution of the PNG must not change the pixel scale.
        $Image.SetResolution($panel.HorizontalResolution, $panel.VerticalResolution)
        if ($Rect.Size -eq $Image.Size) {
            $g.DrawImageUnscaled($Image, $Rect.X, $Rect.Y)
        } else {
            $g.InterpolationMode = 'HighQualityBicubic'
            $g.PixelOffsetMode = 'Half'
            $attributes.SetWrapMode('TileFlipXY')
            $g.DrawImage($Image, $Rect, 0, 0, $Image.Width, $Image.Height, 'Pixel', $attributes)
        }
        $panel
    } finally {
        $attributes.Dispose()
        $g.Dispose()
    }
}

$source = $shot = $left = $right = $overlay = $board = $graphics = $attrs = $null
try {
    $source = [Drawing.Bitmap]::new((Resolve-Path -LiteralPath $Reference).Path)
    $shot = [Drawing.Bitmap]::new((Resolve-Path -LiteralPath $Render).Path)
    $w, $h = $source.Width, $source.Height
    if (($shot.Size -ne $source.Size) -and -not $PSBoundParameters.ContainsKey('Scale')) {
        throw 'Dimensions differ. Specify -Scale to align the render with the reference.'
    }
    $frame = [Drawing.Rectangle]::new(0, 0, $w, $h)
    $rect = [Drawing.Rectangle]::new($OffsetX, $OffsetY,
        [Math]::Round($Scale * $shot.Width), [Math]::Round($Scale * $shot.Height))
    if ($rect.Width -lt 1 -or $rect.Height -lt 1 -or -not $frame.IntersectsWith($rect)) {
        throw 'The render must occupy at least one pixel inside the frame.'
    }

    $points = @()
    if ($Landmarks) {
        $rows = @(Import-Csv -LiteralPath $Landmarks)
        if (!$rows.Count) { throw 'The landmark CSV contains no data.' }
        $points = @(foreach ($row in $rows) {
            if ([string]::IsNullOrWhiteSpace($row.name)) { throw 'Missing landmark name.' }
            $x = Read-Coordinate $row.ref_x $w
            $y = Read-Coordinate $row.ref_y $h
            $u = Read-Coordinate $row.render_x $shot.Width
            $v = Read-Coordinate $row.render_y $shot.Height
            # Project pixel centers using the same rounding as the drawing operation.
            $dx = $OffsetX + ($u + 0.5) * $rect.Width / $shot.Width - ($x + 0.5)
            $dy = $OffsetY + ($v + 0.5) * $rect.Height / $shot.Height - ($y + 0.5)
            [ordered]@{
                name = $row.name
                reference = @($x, $y)
                render = @($u, $v)
                dx = [Math]::Round($dx, 3)
                dy = [Math]::Round($dy, 3)
                distance = [Math]::Round([Math]::Sqrt($dx*$dx + $dy*$dy), 3)
            }
        })
    }

    $left = New-Panel $source $frame
    $right = New-Panel $shot $rect
    $overlay = $left.Clone()
    $graphics = [Drawing.Graphics]::FromImage($overlay)
    $matrix = [Drawing.Imaging.ColorMatrix]::new()
    $matrix.Matrix33 = 0.5
    $attrs = [Drawing.Imaging.ImageAttributes]::new()
    $attrs.SetColorMatrix($matrix)
    $graphics.DrawImage($right, $frame, 0, 0, $w, $h, 'Pixel', $attrs)
    $graphics.Dispose()

    $board = [Drawing.Bitmap]::new(($w*3), $h)
    $graphics = [Drawing.Graphics]::FromImage($board)
    $graphics.DrawImageUnscaled($left, 0, 0)
    $graphics.DrawImageUnscaled($right, $w, 0)
    $graphics.DrawImageUnscaled($overlay, ($w*2), 0)

    $report = [ordered]@{
        reference = [ordered]@{file = (Split-Path $Reference -Leaf); width = $w; height = $h}
        render = [ordered]@{file = (Split-Path $Render -Leaf); width = $shot.Width; height = $shot.Height}
        scale = $Scale
        offset = @($OffsetX, $OffsetY)
        clipped = -not $frame.Contains($rect)
        points = $points
    }
    $dir = (New-Item -ItemType Directory -Path $Output).FullName
    $board.Save((Join-Path $dir 'prancha.png'), [Drawing.Imaging.ImageFormat]::Png)
    $overlay.Save((Join-Path $dir 'sobreposicao.png'), [Drawing.Imaging.ImageFormat]::Png)
    $report | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $dir 'medidas.json') -Encoding utf8
    $dir
} finally {
    foreach ($item in $graphics, $attrs, $board, $overlay, $left, $right, $source, $shot) {
        if ($null -ne $item) { $item.Dispose() }
    }
}
