#requires -Version 7.4
# Test the comparison tool on synthetic data without Blender or game models.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$dir = [IO.Directory]::CreateTempSubdirectory('model-review-').FullName
$tool = Join-Path $PSScriptRoot 'compare-view.ps1'
$ref = Join-Path $dir 'reference.png'
$render = Join-Path $dir 'render.png'
$csv = Join-Path $dir 'landmarks.csv'
$out = Join-Path $dir 'view'
$ink = [Drawing.Bitmap]::new(4, 4)
$paper = [Drawing.Bitmap]::new(12, 12)
$brush = [Drawing.Graphics]::FromImage($paper)
try {
    $brush.Clear([Drawing.Color]::White)
    $ink.SetResolution(72, 72)
    $ink.SetPixel(2, 1, [Drawing.Color]::Black)
    $ink.Save($render, [Drawing.Imaging.ImageFormat]::Png)
    $paper.Save($ref, [Drawing.Imaging.ImageFormat]::Png)
} finally {
    $brush.Dispose()
    $ink.Dispose()
    $paper.Dispose()
}

# Scaling the center (2,1) by 3 places it at (7,4) before translation.
'name,ref_x,ref_y,render_x,render_y', 'point,5,7,2,1' | Set-Content -LiteralPath $csv
$params = @{Reference=$ref; Render=$render; Output=$out; Scale=3; OffsetX=1; OffsetY=-1; Landmarks=$csv}
& $tool @params
$result = Get-Content -Raw -LiteralPath (Join-Path $out 'measurements.json') | ConvertFrom-Json
$point = $result.points[0]
if (!$result.clipped -or $point.dx -ne 3 -or $point.dy -ne -4 -or $point.distance -ne 5) {
    throw 'The measured displacement differs from the 3, -4, 5 test case.'
}
$board = [Drawing.Bitmap]::new((Join-Path $out 'board.png'))
try {
    # Interpolation softens black. The minimum stays at the projected center.
    $center = $board.GetPixel(20,3).R
    if ($board.Width -ne 36 -or $board.Height -ne 12 -or $board.GetPixel(8,3).R -ne 255 -or
        $center -ge $board.GetPixel(19,3).R -or $center -ge $board.GetPixel(20,4).R -or
        [Math]::Abs($board.GetPixel(32,3).R - (255 + $center) / 2) -gt 1 -or
        $board.GetPixel(13,10).R -ne 192) { throw 'Check alignment, alpha and blending on the sheet.' }
} finally {
    $board.Dispose()
}

function Assert-Rejected {
    try { & $tool @params } catch { return }
    throw 'The comparison tool should have rejected this input.'
}
Assert-Rejected # Existing folder
$params.Output = Join-Path $dir 'invalid'
'name,ref_x,ref_y,render_x,render_y', 'point,5,7,4,1' | Set-Content -LiteralPath $csv
Assert-Rejected # Landmark outside the render
$params.Remove('Landmarks')
$params.Remove('Scale')
Assert-Rejected # Different resolutions without explicit scale
if (Test-Path -LiteralPath $params.Output) { throw 'Invalid input wrote files.' }

$same = & $tool -Reference $render -Render $render -Output (Join-Path $dir 'same-frame')
$overlay = [Drawing.Bitmap]::new((Join-Path $same 'overlay.png'))
try {
    if ($overlay.GetPixel(2,1).R -ne 0 -or $overlay.GetPixel(2,2).R -ne 192) {
        throw 'The 1:1 comparison changed the stroke pixels.'
    }
} finally {
    $overlay.Dispose()
}
