---
name: prepare-3d-references
description: Prepare character views for 3D modeling in Blender, organize approved references and calibrate comparison cameras. Use when planning a turnaround or an external image-to-3D proof. To sculpt a region already prepared, use model-3d-character.
---

# Prepare character references

Start with the project’s art direction and approved sources for origin and identity. Identify the direction under study and the requested part. Preserve identity and acting. Keep the study in a separate editable scene.

Generate views after concept approval. Present the reference set before modeling and respect any approval stops specified by the author.

## Body and equipment

Once the concept is approved, list items to build separately. Confirm which views are required for this study.

1. **Body.** Generate one full-body PNG per view. Start with a frontal T-pose with empty hands, arms straight at shoulder height, palms down and feet planted. Preserve clothes, gloves, armor and asymmetries. Remove the listed items. Use the concept as the master and add the front view as a reference for the back. With these three files, generate right and left profiles, a rear three-quarter view and a high-angle view. Hold pose, scale and lighting constant as you rotate the orthographic camera. In profile, the near hand appears end-on over the shoulder. Reserve the rear oblique view for review.
2. **Items.** Generate the front of each complete, isolated item from the concept. Add that front view when generating the back of the same item. Rotate 180° around the vertical axis and preserve orientation, framing, scale and lighting. Show the side facing the wielder, including straps and fastenings. Identify inferences. Add a profile if thickness or a contact point remains ambiguous and affects the shape.
3. **Checks.** Align upright views by the head and soles. Compare shoulders, wrists, waist, anatomical sides and garment cuts. For each pair, check outline, apparent thickness and fastening positions. Estimate scale relative to the body in the equipped artwork. Record which hand holds what, support, finger clearance and contact points at rest and in use. Separate hypotheses to test in 3D from discrepancies requiring art corrections.
4. **Delivery.** Check the required body and item views. An additional equipped pose helps check contacts. Save originals, prompts, ordered inputs and decisions for each part. Present the entire set before starting 3D work.

## Choose the smallest useful set

- Open the original artwork, profile and actual reference files. Check what the author has already approved. For preparation or review tasks, stop before sculpting. For external generation, consult [submission and cost control](references/external-generation.md).
- For a new interpretation, choose one view to govern the design. Cropping one figure from a sheet avoids mixing proposals. When the face is small, generating an enlarged portrait adds hypothetical details that require review. Identify what changed.
- For authorized additional views, request one full-body image per angle. Always supply the main art and the same detail references. Lock the pose, support, equipment, anatomical sides and relative distances between joints. Rotate the camera. Review as a batch or individually as the author directs. Request another generation only to resolve a significant uncertainty.
- Use the front and profile for width and depth. Check the turn and occlusions in three-quarter view. The back clarifies fastenings and overlaps. A top view can clarify hair and shoulders but requires its own projection. Identify inferred angles. For video, discard sections that change identity, expression or lens. Still images suffice to start.
- Save a short record of art version, origin, view, side, scope of approval, hidden parts, discrepancies and chosen source by region. Store studies and external results in a separate folder outside Git.

## Calibrate without distorting the art

For an orthographic camera, choose a common axis through the support point and two vertical levels. Mark them in the original files in pixels from the top left. Use the span occupied by the figure instead of the PNG height. Align by translation and uniform scale. Avoid stretching a view to force a match. Check independent landmarks such as the eyes, chin, wrist and waist. If the body aligns but the head differs, investigate tilt, pose and proportions. For the face alone, a second calibration can use two anatomical levels visible in the face references, excluding the hairstyle.

The [calibration script](scripts/calibrate.py) creates a new scene with cameras and embedded reference backgrounds. Use Blender in background mode with upright images of equal resolution and a new destination. Supply a CSV with matching filenames and independently measured landmarks. To reproduce the setup, use the [worked example with synthetic plates](references/worked-example.md). These example rows are synthetic.

```csv
view,file,yaw,axis_x,top_y,base_y
Front,plate-front.png,0,118,29,282
Right,plate-right.png,90,106,35,277
```

Run from the repository root with Blender on `PATH`. Replace the three input/output paths with your working paths.

```sh
blender --background --offline-mode --factory-startup --disable-autoexec --python-exit-code 1 --python .agents/skills/prepare-3d-references/scripts/calibrate.py -- ./views.csv ./images ./reference-cameras.blend
```

Each row gives the name, file, rotation in degrees, horizontal axis position, top level and base. The front faces −Y. The camera at 90° shows anatomical right, with the face pointing to the right of the frame. The vertical distance between levels equals one study unit, with no assumption about stature. The script checks that camera projections fall within 0.1 px of the supplied landmarks. This tests the transformation without assessing the accuracy of manual landmarks.

In Blender, select the camera and press Ctrl + Num 0 in the 3D view. Enable overlays to see the reference. Camera backgrounds stay out of the render. Reserve an intermediate view for [independent review](../review-3d-model/SKILL.md). Proceed to [sculpting](../model-3d-character/SKILL.md) when requested.

## Provenance

This method adapts [calibration and comparison from Blender Game Skills](https://github.com/majidmanzarpour/blender-game-skills), [angle diagnostics from Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/craft.md) and [view preparation from Blender Character Workflow](https://github.com/icesixgod/awesome-astra-blender-characters/blob/master/README.en.md). The repository tools are original implementations.
