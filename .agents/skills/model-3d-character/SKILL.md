---
name: model-3d-character
description: Sculpt or correct editable character geometry in Blender from multiple views. Use for facial likeness, hair, anatomy, clothing and object contacts. Skip for research, 2D reference generation and lighting-only adjustments.
---

# Model a character from multiple views

Work on one direction and one part at a time. Open the approved art and study images. Confirm the requested region and required approvals before modeling. Full-body views can guide a face-only proof. Review each part internally and obtain the author's evaluation at the agreed stops.

## Define what must hold up as the camera turns

Identify how changes propagate along the kinematic chain. Review the joints, attached items and contact points after each adjustment, even when correcting a single part.

1. Use the [prepared references](../prepare-3d-references/SKILL.md). For each region, choose the image that best resolves its shape, mark hidden areas and identify conflicts between views. Check anatomical sides. Preserve intentional asymmetries.
2. Open an independent scene for each new proposal. Build the distinct form of each artwork from the start. When correcting an approved version, work on a copy and preserve the rest of the assembly.
3. Lock the expression, pose, framing and review lighting. Set up comparison cameras and reserve at least one intermediate angle outside the initial fitting process. If only stills are available, use them. Mark any view without a source as inferred.

## Sculpt the requested part

Block in the masses at low resolution first. Control width from the front, projection in profile and transitions between planes in the oblique view. Use an editable surface with enough resolution to move each plane without creating ripples. Work in matte clay under broad side lighting. Disable outlines, textures and normal corrections during diagnosis.

| Region | Working guide | What must be visible |
| --- | --- | --- |
| Face and ears | [Facial sculpting](references/head.md) | Do the expression and profile hold up without bangs or painted lines? |
| Hair, beard and ornaments | [Locks and attachments](references/head.md#locks-and-attachments) | Which masses overlap and which spaces stay open? |
| Body, clothing, hands and equipment | [Body and contacts](references/body-contacts.md) | Do weight, support, layers and grip work in side views? |

As you increase resolution, keep a version that still lets you move large volumes. If using voxel remeshing, work on a copy before fine detailing and check gaps between nearby surfaces. Increase subdivision only where the next change requires it. Separate geometry that changes silhouette, occlusion or contact from surface marks reserved for finishing.

## Correct and present

Compare the same model with the camera rotating and the pose fixed. Address the worst angle first. Choose one cause, save a variant and repeat the problem view, both neighboring views, the front and the opposite side. If a fix breaks a previously good view, return to the previous version and narrow the affected area. If the cause persists, isolate the volumes and change the hypothesis. Document unresolved issues.

In the [model review](../review-3d-model/SKILL.md), show the reference alongside renders of the same version, including the reserved angle. Identify the editable file, adjustments, inferences and next test. Stop at the agreed part. A static study leaves deformation, rigging and in-game use open.

**Precedents.** [Anime Character Studio](https://github.com/ycwdjb599-hub/anime-character-studio/blob/main/skills/anime-character-studio/references/quality.md) informs angular review. [arjun988’s sculpting skill](https://github.com/arjun988/blender-skills/blob/main/.claude/skills/sculpting/SKILL.md) is a reference for moving from masses to detail. Adapt the techniques to the proportions and finish of the chosen art.
