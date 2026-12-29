---
name: animate-sprites
description: Animate with full-body sprite sheets or interchangeable equipment. Use to plan poses, generate or slice sheets, adjust timing, export GIF or MP4 and compare motion.
---

# Animate with sprite sheets

Keep a capped bank of approved and rejected examples indexed by family, consult only the relevant few and grow it with each decision.

Use one full-body pose per cell. The author directs the action and evaluates the result. The agent prepares the sheet, processes poses, assembles the motion and delivers the requested preview.

## Before generating

- Open the sprite and the project's approved identity, art direction and action references. Preserve the chosen face, equipment sides, pixel scale and support points. To reassemble or validate existing sheets, use the saved originals.
- **Use GPT Images by default.** Use Agy only when the author requests it. If quota runs out or GPT fails, report the problem before switching generators. For a requested comparison, use the same reference, text, view and timing. Record differences in format or generator limits.
- Work in a new project scratch folder outside version control. Save the input, exact request, original output and configuration. Keep alternatives under review in that folder.

## Design the action

For spells, follow the [spell sequence workflow](references/spell-sequences.md) from the brief through combat integration.

Before producing an attack or spell, the brief answers: (1) How is it telegraphed? (2) What happens on contact (pause, sound, camera)? (3) What does it leave on the subject, the light and the ground? (4) Is the moment small or big? Small moments mark only the subject; big ones (critical, strong ability, defeat) mark all three. Marks are visual only, fade out in about 30 s, and must never read as a danger zone.

Every key pose of every animation defines the face of whoever acts and whoever receives the action: eyes, brows and mouth. The pose sheet shows these faces enlarged so the author can approve them with the poses. Characters without a human face react with the body instead.

For a new action or changed pose, research the gesture, show only static key poses and stop for the author's explicit approval before producing the full sheet. For interchangeable equipment, obtain this decision before generating the full guide. Guide approval is still required before extraction.

**Three stops for an approved character.** For a new action or spell by a character whose model the author already approved, stop for explicit approval at (1) direction, meaning the idea, static key poses and intended sound; (2) sounds, sent as audio only; and (3) the final video with sound. Make the decisions in between, including effect stills and integration on a branch, and report them at the next stop. Merge to `main` only after the third approval. New characters, 3D models and sprite guides keep all their existing stops.

Use the project’s final frame dimensions and export standard. Keep the original at its native resolution. The preview may use a different scale. Check expression and overlaps at both ends of the motion.

Specify the view, grid, reading order, pose in each cell and points that must stay fixed. Separate preparation, contact, extension and recovery where appropriate. Leave room for weapons and effects. For a solid background, choose a color absent from both the character and the magic.

For plucking, specify which hand plays and which supports the instrument. For walking, identify the advancing leg at each foot plant. For effects, specify the path and keep the face readable.

## Interchangeable equipment

Use an equipment guide for actions with interchangeable items. Keep the full sheet for fixed equipment. Group item definitions by grip family. Record a distinct trajectory for each character and view.

1. Check the family, hand and strike type. The validated case uses a rigid one-handed item, planted feet and an axis readable in the image plane. Keep a fixed shield on the body. If the action exceeds these limits, explain the gap and propose a focused proof.
2. Generate the full gesture holding a thin lime-green rod with a cyan tip and magenta pommel. Keep fingers in front of the grip, with no glow or trails. Reserve these colors and leave room for the longest item. Use a transparent background.
3. For a new guide, show a static sheet and a simple playback preview. **Wait for guide approval before extraction.** Use a local tool that tracks the colored guide and the hand mask, or record the tip, pommel and grip pixel coordinates in a CSV for each cell. Scale and rotate each transparent item image onto the same grip axis. Composite the item under an isolated hand mask and over the body. Use reference-scale items with compatible grips.
4. Extract once. Reapply compatible item definitions using the same track and masks. Check the CSV and inspect estimated poses, finger overlap, support, coverage, edges and scale. The body layer may have gaps in the guide area. They must disappear in the composite. Stop if any check fails.
5. Show the guide and variants in sync. Preserve the source, prompt, configuration, track and approved layers. Reuse item art without generating a new sheet for each weapon.

## Assemble and verify

1. Check the supplied grid and pose order. Configure your sheet tool with the grid, pivots and sequence for the supplied art. Export a preview and verify the input paths if you move the configuration.
2. Inspect the crops against a contrasting background and check transparent gaps. Adjust boundaries if a spark is missing or part of a neighboring pose remains. For jumps and creatures without boots, set the support point per pose to preserve the intended height.
3. Watch at least two cycles or two runs of the action at viewing scale and in detail. Check contacts, jitter, hand switches, silhouette and the final transition. If you make a separate touch-up, preserve the original motion for comparison. Identify which effects came from the drawing and which came from cropping.
4. Deliver the transparent sheet and a GIF or MP4 preview. For comparisons, label and synchronize the versions. Follow the [visual review](../review-visuals/SKILL.md) and report limitations. This preview does not validate rotation or zoom in the game scene.

For each new animation, include in Git only the result approved by the author and the files needed to reproduce it. Preserve the source sheet, prompt, configuration with valid relative paths and essential adjustments. Reuse references already under version control. Check the diff before committing. Approval of a technique does not automatically approve an animation.
