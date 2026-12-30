---
name: produce-block-style-3d
description: Prepare views, model, shade and review block-style characters in Blender and Godot. Check equipment contacts, camera calibration and static exports before rigging.
---

# Produce block-style 3D characters

For an exact reproduction, follow the approved source and export settings and preserve the approved result. Use that work for visual comparison only. For rigging, motion or a cutscene, use [animate-3d](../animate-3d/SKILL.md). Do not copy the original runtime hierarchy.

## Mandatory approvals

Work on one proposal and one part at a time. Resume at the first unapproved stage for **this version**. Stop after each stage for explicit author approval, including in delegated work and `/goal`. Only the author can waive a named stage or stop. Never start blocked work in parallel. Save the version, exact prompt, ordered inputs, discrepancies, decision and next step. Keep unapproved proposals outside Git.

1. **Concept and guard.** Consult [art direction](../game-art-direction/SKILL.md), the origin guide and approved identity. Record two distinguishing cues beyond color. Use [visual concept creation](../create-visual-concept/SKILL.md) and ImageGen for one static full-body three-quarter image in the initial combat guard. Show readiness, equipment sides and contact points. Get approval of both identity and guard before views. A changed guard also needs a 2D still before moving the rig.
2. **Body and equipment.** Follow [reference preparation](#body-and-equipment). Show six empty-handed T-pose views plus isolated front and back images of every main item. Check fit, clearances and proportions. Present discrepancies with the entire set. Wait for approval before building any part. Approval of views, external generation and sculpting are distinct decisions.
3. **Static model.** Compare the finished assembly with the art, reserved rear oblique view and tactical views. Show equipment contacts and materials. Wait for approval before animation or game integration. Model approval never approves a new action. Follow the [motion stops](../animate-3d/SKILL.md#verify-and-stop) for poses and clips.

## Body and equipment

Use the approved concept as the master. Generate front and back first, arms extended at shoulder height, palms down and feet planted. Use those views with the concept for both profiles, rear three-quarter and high angle. Preserve asymmetries and anatomical sides. Rotate each item 180° to show fastenings on its reverse. Align by head and soles. Choose the clearest source for each region and flag inferred depth. Reserve the rear oblique angle for review.

For a study, use [calibration and comparison](references/calibration.md) and the [worked example](references/worked-example.md). The reference camera axis in Blender is separate from the exported Godot forward axis. Consult [external generation](references/external-generation.md) before submitting any source or incurring costs.

## Build for the shared rig

- Open the project style sheet and construction notes. Align references by landmarks. Resolve silhouette, thickness and negative space in plain volumes. Model items before closing grips. Review the entire chain from support through shoulders, cuffs, hands and item.
- Keep editable blocks in Blender. Follow the [rig and skin contract](../animate-3d/SKILL.md#bind-and-import) for export. Plan separable pieces at construction time. Paint smaller details on padded UV islands with nearest filtering and clustered shadows. Preserve the palette in the renderer.
- Compare close and field references. Recalibrate height, framing and pixel density per character. Check the orthographic unit projection, four samples per logical pixel, one-pixel outline, depth contacts and face visibility at both tactical distances. Rotate the camera around the static pose. Record occlusion, cost and defects in [model review](#review-the-export).

- For detailed studies open only the relevant notes on [head and hair](references/head.md), [body and contacts](references/body-contacts.md) or [ink](references/ink-study.md). Keep an editable source. Diagnose silhouette in clay, then compare flat color, lighting, material ramps and outlines one change at a time. Check that surface marks stay attached as the view turns.

## Review the export

Reopen the export and inspect scale, axes, materials and part visibility. Match view, pose, crop, lighting and projection to the reference. Compare front, profile, reserved oblique and tactical size. Inspect hands, sleeve clearance, equipment sides and shadow alignment. For a correction, repeat the weakest view and the previously good views. Report the editable source, mismatches and untested behavior. [Visual review](../review-visuals/SKILL.md) of stills cannot establish motion quality.
