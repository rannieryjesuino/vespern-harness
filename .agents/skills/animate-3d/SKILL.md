---
name: animate-3d
description: Rig, source, retarget, stage or review 3D character motion in Godot, including locomotion, combat events, expressions and dialogue shots.
---

# Animate 3D characters

**Humanoid acting is reusable clip data on `humanoid_v1`.** Never write joint rotations in GDScript or Python to invent a performance. Code selects clips, moves the actor, drives named states and solves constraints. Only explicitly designated nonliving creatures may use sparse procedural motion on a few bones for a dry rhythm. Give fauna their own skeleton profile and use Mesh2Motion creature clips.

## Find the motion

Start with the project's example bank. Open up to three relevant cases for the gesture, pose or effect. Check origin, equipment, weight transfer and contact against motion references. Record what is missing. Only play registered `id` values from the project animation manifest. Example IDs include `Idle`, `Walk` and `Run`. Source search results are candidates, never invented IDs.

1. **CC0 first.** Search KayKit Character Animations, then Quaternius UAL 1 and 2 (June 2026 or later, in-place and root-motion pairs), then Mesh2Motion, especially for fauna. Check the exact release, source URL, hashes and included license before import.
2. **Mixamo for gaps.** Use the connected Codex or Claude browser extension in the owner's signed-in [Mixamo](https://www.mixamo.com/) session. Search animations and packs by action, weapon, stance and direction. Show up to three real names and URLs, the search terms and fit issues. If a URL only restores the search, label it. Without a connected browser or login, check the owner's local catalog or give the owner the exact query and ask for names or links. Do not ask for credentials, assume an empty search or skip to capture.
3. **Video to 3D mocap** only after checking packs. For instrument playing, dramatic dialogue or signature attacks, use authorized footage. MediaPipe on local CPU gives offline timing sketches with uncertain depth and fingers. Test a short take on Rokoko Vision's free tier if available. For final acting, batch 10–20 gestures in one commercial month of QuickMagic Basic. Recheck current terms and obtain explicit approval before uploads, subscriptions or costs.

**Never put Mixamo FBX, GLB or any derivative in Git or the public mirror**, including renamed, baked or retargeted data. Keep authorized local evaluations outside the checkout. No exceptions for embedded clips. Exclude LaFAN1 (NC-ND), Bandai Namco (NC), GVHMR, SMPL/SMPL-X (research restrictions), MoCap Online (AI restrictions) and HY-Motion. Check provenance manually even when the scanner passes.

## Bind and import

Use Blender 5.1.2 and Godot 4.7.2 GL Compatibility. New humanoids and NPCs start on this contract. Migrate one actor at a time behind the shared actor API (Strangler Fig). Keep existing combat working between slices.

- **Rest.** Export to a T-pose facing `+Z`, floor at `Y=0`, separate `Root` above `Hips`, baked scale `1.0`, metadata `rig_version = "humanoid_v1"`. Use `Skeleton3D`, `%GeneralSkeleton`, `SkeletonProfileHumanoid` and a `BoneMap`. Never scale the skeleton at runtime.
- **Skin.** One body mesh, one weight of `1.0` per vertex. Keep the face, weapons and hideable pieces separate. Preserve packed palette data in UV2 and the production pigment and outline shaders. Shadow meshes share the same skeleton. No per-block node rig or shadow clock.
- **Equipment.** Follow with `BoneAttachment3D` and align the item's `Grip` (`Marker3D`). Keep `override_pose` off. Bow → `Hand_L`, sword → `Hand_R`, shield → `Shield` on the left forearm, two-handed instrument → `Chest` on the torso with IK for both hands.
- **Libraries.** Apply a shared retargeting preset before import and export verified clips afterward. Rename bones, overwrite axes and normalize position tracks. Strip unmapped tracks only from body libraries. Save shared `AnimationLibrary` resources by function in the project animation directory. Keep source, URL, license, SHA-256, `no_git`, rig, duration, loop, `stride_m`, markers, tags and status together. Extend and verify mappings and reproducible hashes before admitting another CC0 source. Never relabel an input. Audit both working files and the final Git index for forbidden signatures, undeclared assets and mismatches against independently verified export hashes. Only verified CC0 exports can ship through this gate.

## Drive the actor

Give old and new actors a shared migration API. Call `play_action(id, target)`, `marker_time(id, marker)`, `socket(slot)`, `set_face(state)` and `equip(slot, scene)`. Treat missing markers and unknown IDs as failures. Legacy internal clips are comparison fixtures. The stage demonstrates the rig. Combat migration is separate.

1. **Grid.** Code moves the actor. Use in-place clips. For routes longer than one square, run at **0.25 s per 1.5 m square (6.0 m/s)**. Playback rate = speed in m/s × clip duration / `stride_m`. Measure stride from matching root motion at the target's motion scale. For example, `Run` (`Sprint_Loop`) gives `6 × 0.666667 / 3.566784 ≈ 1.12×`. Use a short step or `Walk` for exactly one square and for cutscenes. Check sliding before adding IK.
2. **Events.** Use Animation Markers and one clock per actor. Dispatch each crossed event once (`previous < marker_time <= current`). Handle time zero on entry and split wraps into intervals. A seek or skip must reconcile pending results exactly once. Never drive combat from a Call Method Track. Seeks and stops can skip callbacks and shadow playback can duplicate them. Reserve callbacks for disposable decoration.
3. **Body and face.** Layer locomotion → full-body `OneShot` → upper-body `OneShot` filtered from `Chest`, excluding `Hips`. Keep eyes, brows and speech out of body clips. Use a separate facial `AnimationPlayer` for discrete `set_face` cues, independent of the body's `AnimationTree` with `deterministic = true`. A `SkeletonModifier3D` can apply named face states after mixing. Validate the face after mixing, including transitions back to neutral.
4. **Modifiers in order.** Ground correction → `LookAtModifier3D` (parent before child) → `TwoBoneIK3D` (mandatory `pole_node`) → `SpringBoneSimulator3D` (2–4 rigid bones per chain, scale 1.0, `reset()` on cuts). Ramp IK influence only during contact. Use a straight root ramp and fixed `Marker3D` foot plants on known stairs. Target instrument grips in item space.
5. **Cutscenes.** Use short beats per shot or line. Dialogue controls waits and loops. Assign one writer per bone in each beat. Natural completion and skip share idempotent `apply_final_state()`. Cancel cues, settle results, restore camera, equipment, face and control. Test repeated skip before, at and after contact. For portraits, keep the [line map approval](../choose-dialogue-portraits/SKILL.md).

## Verify and stop

Use one permanent animation stage. Never build disposable scenes or projects per take. Load the actor, library, clip ID, camera, expression and playback rate as inputs. Run [Godot silently](../godot-gdscript/SKILL.md) and use headless mode for numerical checks. Capture from the viewport at a fixed frame rate into a fresh external directory. Verify frame count, dimensions and full video decoding.

Run the numeric validator **before visual review**. Sample post-modifier poses inside `Skeleton3D.skeleton_updated`. Outside that signal the engine restores the pose. Require fresh samples, valid tracks, marker times, soles, loop seam, grip and face isolation. Check logs and exit status. After blocking approval, inspect a 12-frame board and 1× MP4 at the near and far tactical cameras (for example, 18 and 32 m), plus profile and close views for contacts and faces. Check starts, loops, transitions and shadow sync.

- **Selection.** Show three raw candidates as static keys before polishing one. If fewer exist, list the gap. For restricted sources show catalog links only. Show weight, contacts, recovery and enlarged faces of actor and recipient using named states. Get explicit approval of new or changed poses before animation. Only the author can waive a specific stop, including in delegated work and `/goal`.
- **Tier C** routine library reuse gets one batch review on the stage. Batch new keys as stills first if any pose changes. **Tier B/A** custom actions and signature performances on approved models have three stops. First, direction with static keys and intended sound. Second, sounds alone. Third, final video with sound. Wait for explicit approval at each. Keep [spell beats](../animate-sprites/references/spell-sequences.md), [audio review](../game-audio/SKILL.md), layered mixing and the GLB review tool in their existing roles.
- **Budget.** Two attempts per clip maximum. After two rejections change source or clip. Never keep retrying a prompt. A fix repeated across three clips becomes a shared layer or import preset. Record decisions, evidence and unresolved defects. Never approve your own work.
