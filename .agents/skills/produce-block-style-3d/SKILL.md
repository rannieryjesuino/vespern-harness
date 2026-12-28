---
name: produce-block-style-3d
description: Produce rigid block-style characters with pixel art textures, controlled outlines and real-time effects.
---

# Produce block-style 3D characters

Bring the approved style reference, character identity, target renderer, tactical camera, pixel scale and equipment list. To reproduce an approved asset, use its existing source scene and export settings. For an adaptation or new asset, work on a copy and obtain the approvals below. Work on one part and one proposal at a time.

## Mandatory approvals

For spells, start with the [spell sequence workflow](../animate-sprites/references/spell-sequences.md) before planning poses.

1. **Concept and guard.** Following [visual concept creation](../create-visual-concept/SKILL.md), present one full-body three-quarter image showing the intended initial guard, silhouette and equipment contacts. Get explicit approval of identity and guard before producing views.
2. **Views and equipment.** In [reference preparation](../prepare-3d-references/SKILL.md#body-and-equipment), produce six empty-handed body views and isolated front and back views of each principal item. Keep the concept as the identity reference. Present all views, discrepancies and a proposed source per region. Get explicit approval of the set before building geometry.
3. **Static model.** Build one part at a time with internal review. Show the complete assembly with finish, source comparison, reserved oblique angle and final viewing scale. Get explicit approval before animation or integration.
4. **Key poses.** For a new move or revised pose, research the gesture and show static keys. Check preparation, weight transfer, object contacts and recovery. Apply the [facial expression rule](../animate-sprites/SKILL.md#design-the-action) when preparing the key poses. Get explicit approval before animating or using the poses as the basis for other actions.
5. **Animation and integration.** With the poses approved and integration in scope, validate a short clip in the target renderer, then expand within the approved task.

Only the author can waive a stop, for the stated scope. Save the version shown, ordered references, exact prompt and approvals. Distinguish an approval from permission to work on the next stage.

## Model and paint

1. Align the body references by landmarks. Select the authority for silhouette, frontal width, depth and clothing layers. Use one reserved oblique view for evaluation. Mark inferred regions.
2. Block rigid shapes with readable thickness, contact and negative space. Sculpt or model the equipment before closing the grip. Reserve painted details for cases that do not affect silhouette or contact. Compare before adding detail.
3. Unwrap onto a padded atlas at the intended texel density. Use nearest filtering where the renderer supports it. Group shadows and highlights in readable pixel clusters. Compare unpainted geometry before correcting the atlas or shader.
4. Plan the pivot hierarchy from body support to limb, hand, cuff and item. List which surfaces must meet and which require clearance. Inspect the whole chain through the relevant poses and intermediate frames after any pivot or item change.

## Animate and render

- Start with one short cycle. Validate foot support, item grip, sleeve overlap, silhouettes and expression throughout the turn. For loops, avoid sampling the endpoint twice. Add secondary movement after the main action reads. Use localized deformation if rigid volumes cannot preserve a necessary fold or contact.
- In the target engine, calibrate orthographic framing, pixel density and outline width with the closest and farthest approved views. Use distance changes to reveal thickness and jitter. Compare a static pose with orbiting camera and a moving clip with fixed camera before combining both.
- Audit the renderer's masks, material ramps, part groups, atlas padding and post-processing together. If facial marks are projected separately, restrict painting to the visible face and recheck seams and deformation. For 2D effects anchored in 3D, validate trigger timing, contact point, depth ordering and occlusion against environment and limbs.

Use [3D model review](../review-3d-model/SKILL.md) for comparable views and the export check. Record the runnable revision, cost and defects. Keep the accepted baseline if a new version reduces readability.
