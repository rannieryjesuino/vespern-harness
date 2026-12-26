---
name: shade-3d-character
description: Develop or diagnose materials, painting, lighting, shadows, outlines and hatching for 3D characters in Blender. Also use to plan how to preserve the finish in Godot. For shape and proportions, use model-3d-character.
---

# Finish 3D characters

Work on the authorized part and direction. For planning or review requests, limit work to analysis. To produce art, apply the [game’s art direction](../game-art-direction/SKILL.md) and consult the [proposal references](../prepare-3d-references/SKILL.md). An approved view guides the study. The author still decides on the model and its use in the game.

## Decide what the light must reveal

1. Open the reference and render at the same angle and size. Identify the largest shadow mass, the light transition that defines the expression and the contact between two parts that must stay readable. Save these crops for comparison.
2. Examine the same region with a gray material, neutral lighting and linework off. If the eyelid already cuts through the surface or the chin silhouette differs, return the issue to [modeling](../model-3d-character/SKILL.md). If the shape is correct in gray, isolate the contributions of color, normals, light and lines.
3. Choose a treatment specific to the art. For **engraving or hatch marks**, read the [synthetic study](references/ink-study.md). For a painted miniature, evaluate roughness, wear and response to area lights. For a banded illustration, evaluate the shape of the shadow boundary and eyelid stability first. Changing only the palette between directions hides construction differences.

## Run a comparison

On a copy, preserve the reference camera, pose, scale, background, resolution, engine, exposure and color transform. Duplicate the material if other objects share it. Record the effective light source. A key light computed with a fixed vector in the nodes stays fixed when a lamp moves.

- Start with unlit local color, then introduce the large shadow groups. Compare in grayscale. Improve readability with linework and add fine texture last.
- Save a version for each major change. Toggle one layer at a time against the same control. If lines seem to help only by darkening the image, compare crops with painting off and on, each with and without lines.
- Distinguish two defects. When only the camera orbits, a brushstroke attached to the object must stay at the same mesh point. When only light direction changes, a dynamic shadow must respond. Record intentionally fixed shadows and highlights.
- Examine the worst angle, its neighbors and the view that already worked. Compare the close-up and the reduced view at the requested distance. If a fix closes an eye or erases a previously clear contact, restore the previous version and restrict the mask to the defect.

Send comparable renders, the editable file, changed parameters, texture dependencies and limitations to [model review](../review-3d-model/SKILL.md). State when you evaluated only static poses. Show this stage before proceeding to the next.

## Plan for the target

**Pre-rendered image.** The compositor and camera lines can contribute to the final image. Check alpha, halos and line weight on light and dark backgrounds at output resolution. A studio downscale establishes readability only at that reduction.

**Real-time model.** When authorized to test the transfer, use an isolated project with the same renderer. [Godot’s Blender import](https://docs.godotengine.org/en/4.5/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html) goes through glTF. Plan to recreate ramps, stylized lighting and lines in the target material. Separate stable paint from shadows that must respond to the scene.

- Store color in sRGB and treat masks, occlusion and normals as data. In the [Godot shader](https://docs.godotengine.org/en/4.5/tutorials/shaders/shader_reference/shading_language.html), mark color textures with `source_color`. Document channels and UVs for each map. When transferring detail between meshes, test projection on a difficult region before the full atlas, with enough padding for smaller mip levels.
- Check which renderer the target project uses before choosing a sampling or outline technique. In Godot 4.5 with `gl_compatibility`, the [screen normal and roughness texture](https://docs.godotengine.org/en/4.5/tutorials/shaders/screen-reading_shaders.html) is unavailable. For a first test, use UV ink for internal lines and a shell for the silhouette. Check geometry cost and normal continuity at seams. Preserve the project renderer.
- Reimport into an empty scene. Isolate colors first and display each mask in grayscale. Only then enable shading and outlines. Compare with the reference render at the same view, resolution and lighting. Report separately what worked in Blender and in the game.

## Provenance

Adapted from arjun988’s review criteria for [look development](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/lookdev/SKILL.md) and [texture preparation](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/texture-workflow/SKILL.md) and EL4CTEO’s [shading and ink](https://github.com/EL4CTEO/blender-skills/blob/main/skills/blender-stylized-npr/SKILL.md) options. This procedure does not depend on those packages’ scripts.
