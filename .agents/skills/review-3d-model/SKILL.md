---
name: review-3d-model
description: Compare renders of a 3D mesh against reference art across multiple cameras. Use to locate discrepancies in shape, finish or in-game readability and regressions after export. For standalone illustrations, use review-visuals.
---

# Review a 3D model

Respect the current scope and the author’s stopping point. Reviewing a deliverable does not authorize generating another, spending credits or proceeding to another part. Use the [visual review](../review-visuals/SKILL.md) criteria. For comparisons between techniques, also follow [visual-experiment](../visual-experiment/SKILL.md).

## Separate cause from symptom

For characters, check how each correction affects linked joints, attachments and contacts before accepting it. If a mandatory view is missing, mark the review as pending.

1. **Camera.** Identify file, version, frame, pose and view. Keep projection, angle, lens or orthographic scale, crop, dimensions and lighting fixed across attempts. If you have only external images, label assumptions. Recapture the model at the artwork’s angle when possible. A common shift across all points suggests a registration problem.
2. **Volume.** Check front, profile and three-quarter views of the same geometry. Reserve an intermediate view outside the adjustments to reveal transition errors. If the facial silhouette matches but the expression differs, inspect the spaces between the far eye, temple and nose, eyelid tilt and mouth corners. Hide hair and finishing layers when they obscure the diagnosis.
3. **Finish.** Compare clay and final color in the same pose. A groove in both calls for inspection of the mesh, normals and overlapping surfaces. If it appears only in color, isolate light, mask, texture and linework. Inspect openings and separation at the object contacts included in the current stage.
4. **Use.** For combat, check readability at the intended camera and scale. For a performance, watch the transition, including occlusions. Camera rotation does not demonstrate deformation. If the deliverable includes an export, reopen the file in a clean scene or at the requested destination. Check scale, axis, materials and, where present, rig and poses. Identify untested aspects.

## Compare one view

The [local comparison tool](scripts/compare-view.ps1) uses PowerShell 7.4+ on Windows. Elsewhere, use the same framing and a 50% blend in the compositor. Run from the repository root with PNGs of a single view and a new output folder outside the repository.

```powershell
$dir = '../model-review-example'
./.agents/skills/review-3d-model/scripts/compare-view.ps1 -Reference "$dir/reference.png" -Render "$dir/render.png" -Output "$dir/compared-profile"
```

- For matching frames, start without adjustments. For different resolutions, supply `-Scale` explicitly. For a 1200 px render with the same field of view as an 840 px reference, use `-Scale 0.7`. Uniform scaling starts at the top left. Then `-OffsetX` and `-OffsetY` shift the render in reference pixels. Never adjust parts separately to force a closer shape match.
- `prancha.png` shows the reference, aligned render and blend. `sobreposicao.png` isolates the blend. Gray fills transparency and areas outside the render. The tool preserves opaque paper without guessing a cutout. `medidas.json` records the parameters and uses `clipped` to indicate whether the render frame was cropped.
- To measure, pass `-Landmarks "$dir/marcos.csv"`. Mark points visible in both original files using integer coordinates from (0, 0) at the top left. Reserve points independent of those used for alignment. This synthetic CSV example includes a header and one point per row.

```csv
name,ref_x,ref_y,render_x,render_y
chin,424,588,609,836
ear,290,371,422,526
```

The JSON reports the aligned render’s difference from the art. Positive `dx` and `dy` indicate right and down. `distance` measures the distance between projected centers in reference pixels. Without a CSV the list stays empty. Account for manual marking precision. Point proximity and silhouette overlap cannot measure expression or style. The [local test](scripts/verify.ps1) checks position, blending, transparency and invalid inputs with synthetic images.

## Decide the next action

Present the sheet for the current part, the weakest view, the discrepancy and what it compromises. Distinguish visual likeness, technical integrity and source gaps. If authorized to correct the issue, save a candidate version. Repeat the weak view, neighboring views, opposite side and previously accepted view. Keep the fix only if it resolves the issue without regression. If references disagree, consult the [view hierarchy](../prepare-3d-references/SKILL.md) before changing the shape. Wait for the author’s decision on the next stage.

Fixed-camera comparison and reimport follow [Blender Game Skills](https://github.com/majidmanzarpour/blender-game-skills). Reserving angles and diagnosing in clay follow [Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/craft.md). Manual measurement is a local adaptation for art on an opaque background.
