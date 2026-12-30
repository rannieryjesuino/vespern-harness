# Calibrate and compare

## Register the views

For an orthographic camera, choose a common axis through the support point and two vertical levels. Mark them in the original files in pixels from the top left. Use the span occupied by the figure instead of the PNG height. Align by translation and uniform scale. Avoid stretching a view to force a match. Check independent landmarks such as the eyes, chin, wrist and waist. If the body aligns but the head differs, investigate tilt, pose and proportions. For the face alone, a second calibration can use two anatomical levels visible in the face references, excluding the hairstyle.

The [calibration script](../scripts/calibrate.py) creates a new scene with cameras and embedded reference backgrounds. Use Blender in background mode with upright images of equal resolution and a new destination. Supply a CSV with matching filenames and independently measured landmarks. To reproduce the setup, use the [worked example with synthetic plates](worked-example.md). These example rows are synthetic.

```csv
view,file,yaw,axis_x,top_y,base_y
Front,plate-front.png,0,118,29,282
Right,plate-right.png,90,106,35,277
```

Run from the repository root with Blender on `PATH`. Replace the three input/output paths with your working paths.

```sh
blender --background --offline-mode --factory-startup --disable-autoexec --python-exit-code 1 --python .agents/skills/produce-block-style-3d/scripts/calibrate.py -- ./views.csv ./images ./reference-cameras.blend
```

Each row gives the name, file, rotation in degrees, horizontal axis position, top level and base. The front faces −Y. The camera at 90° shows anatomical right, with the face pointing to the right of the frame. The vertical distance between levels equals one study unit, with no assumption about stature. The script checks that camera projections fall within 0.1 px of the supplied landmarks. This tests the transformation without assessing the accuracy of manual landmarks.

## Compare one view

The [local comparison tool](../scripts/compare-view.ps1) uses PowerShell 7.4+ on Windows. Elsewhere, use the same framing and a 50% blend in the compositor. Run from the repository root with PNGs of a single view and a new output folder outside the repository.

```powershell
$dir = '../model-review-example'
./.agents/skills/produce-block-style-3d/scripts/compare-view.ps1 -Reference "$dir/reference.png" -Render "$dir/render.png" -Output "$dir/compared-profile"
```

- For matching frames, start without adjustments. For different resolutions, supply `-Scale` explicitly. For a 1200 px render with the same field of view as an 840 px reference, use `-Scale 0.7`. Uniform scaling starts at the top left. Then `-OffsetX` and `-OffsetY` shift the render in reference pixels. Never adjust parts separately to force a closer shape match.
- `board.png` shows the reference, aligned render and blend. `overlay.png` isolates the blend. Gray fills transparency and areas outside the render. The tool preserves opaque paper without guessing a cutout. `measurements.json` records the parameters and uses `clipped` to indicate whether the render frame was cropped.
- To measure, pass `-Landmarks "$dir/landmarks.csv"`. Mark points visible in both original files using integer coordinates from (0, 0) at the top left. Reserve points independent of those used for alignment. This synthetic CSV example includes a header and one point per row.

```csv
name,ref_x,ref_y,render_x,render_y
chin,424,588,609,836
ear,290,371,422,526
```

The JSON reports the aligned render’s difference from the art. Positive `dx` and `dy` indicate right and down. `distance` measures the distance between projected centers in reference pixels. Without a CSV the list stays empty. Account for manual marking precision. Point proximity and silhouette overlap cannot measure expression or style. The [local test](../scripts/verify.ps1) checks position, blending, transparency and invalid inputs with synthetic images.

## Sources

This method adapts [calibration and comparison from Blender Game Skills](https://github.com/majidmanzarpour/blender-game-skills), [angle diagnostics from Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/craft.md) and [view preparation from Blender Character Workflow](https://github.com/icesixgod/awesome-astra-blender-characters/blob/master/README.en.md). The repository tools are original implementations.

**Precedents.** [Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/quality.md) informs angular review. [arjun988’s sculpting skill](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/sculpting/SKILL.md) is a reference for moving from masses to detail. Adapt the techniques to the proportions and finish of the chosen art.

Adapted from arjun988’s review criteria for [look development](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/lookdev/SKILL.md) and [texture preparation](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/texture-workflow/SKILL.md) and EL4CTEO’s [shading and ink](https://github.com/EL4CTEO/blender-skills/blob/main/skills/blender-stylized-npr/SKILL.md) options. This procedure does not depend on those packages’ scripts.

Fixed-camera comparison and reimport follow [Blender Game Skills](https://github.com/majidmanzarpour/blender-game-skills). Reserving angles and diagnosing in clay follow [Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/craft.md). Manual measurement is a local adaptation for art on an opaque background.
