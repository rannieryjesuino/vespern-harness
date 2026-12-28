# Spell sequences

Reserve the full sequence for spells cast from slots and for focus spells. Keep other actions short.

- Reuse each character's casting performance within a spell family (care, harm or weaken).
- Give each spell one effect shared by all casters. Anchor it to the gesture and the targets.
- Each character has an exclusive casting sound (instrument and voice) for each spell family. Store the spell sound in a separate audio file and share it across all casters like the visual effect.
- Use a common sequence for the camera, title, sound cues, results and return to play.

For area spells, frame the group under one large effect. Everyone reacts and shows their result together. Healing one target at a time repeats the wait for every recipient.

## Approval order

**Stop for explicit author approval after each stage.** Lock approved work. If motion reveals a defect, show the frames and explain the impact. Ask before changing the approved design.

1. **Script and timing.** Decide which actions qualify, the duration and what the player should notice at each beat. Step through references frame by frame. Use the source frame rate to time preparation, release, travel, impact and recovery. Measure overlaps and gaps. Separate those observations from the proposed timing.
2. **Key poses.** Follow the [action brief, blocking and expression rules](../SKILL.md#design-the-action). Show the caster's gesture and the recipients' reactions without effects.
3. **Body, mouth and sound.** Animate continuously between approved poses. Measure hand, prop and head displacement frame by frame and inspect sudden jumps. In parallel, follow [game audio](../../game-audio/SKILL.md#scope-one-decision) for authorized sound sketches. Match pixel art mouth shapes to each take of invented syllables or humming. Never use real words. Obtain approval of both motion and sound.
4. **Effect stills.** Show origin, path and peak in the actual game scene with the approved poses. Include the tactical view and enlarged reaction. Fix silhouettes, lighting and overlaps while changes are cheap, before animating the effect.
5. **Combined proof.** Animate the approved shapes and play all layers together outside combat. Align the sound attack with the gesture and its brightest accent with the visual peak and result number. Compare spectra over matching passages of the proof and the author's reference. Report what you measured and leave the listening decision to the author.

**Combat comes last, with separate authorization.** Allow skipping throughout. Test skipping before, at and after impact, repeated input and natural completion. Apply the result exactly once. Cancel pending cues, fade audio and restore the tactical view, lighting and poses.

- Fade units and scenery that obscure the caster, recipients or effect until nearly transparent. Restore their opacity when they clear the view, the sequence ends or the player skips.
- Pull back only as far as needed to fit caster and target together. Preserve the exact framing at distances that already fit.
- Prepare shaders, materials and sounds before the first cast. Compare frame times during the first cast with idle combat in a real window under the same settings.
- Test a target facing away, a target at maximum range, a self-cast and a fallen target from all four camera directions.
- Where a ribbon wraps around a character, check each turn in projection. Taper the ribbon there to avoid a straight edge.

## Visual checks

Draw light inward before release. Dim the surroundings, keep only participants in full color and let the effect light the ground along its path. Keep the body of the effect saturated at medium value. Save near-white for peak accents. Respect reserved colors, such as lilac for corruption. Use no full-screen flashes and at most three flashes in any second. Ease the camera without shake. Check every frame for trails or glints crossing the recipient's eyes.

## Worked example · healing spell

Choose timing, shapes and mood for each spell. A damaging spell can have a different rhythm and sound.

| Seconds | Action and cues |
| --- | --- |
| 0–0.85 | The caster draws in as light converges on the strings. Overlap the camera move, spell title and pause in play. |
| 0.93–1.70 | The string attack starts the expanding ring. Its full outline reads at 1.20. |
| 1.70–2.40 | Four broad green ribbons taper at the ends. Vary their heights and move folds and highlights along their length. The camera follows without cutting, framing both characters at 2.10. |
| 2.40–2.60 | Hold on the recipient. Only a thread of voice remains. This empty beat gives the heal weight. |
| 2.60–2.95 | Reveal the spiral from feet to head as the recipient relaxes. The number fades in from 2.90 to 2.95. The treble peaks at 2.945, just before the light peaks at 2.95. |
| After 2.95 | Rotate the spiral only as it dissolves softly. Earlier rotation swept a glint across the eyes. |
| 4.00–4.50 | Ease back to tactical view and guard. The recording allows another 0.80 s for the sound to decay. |

Draw one of four voice takes, excluding the previous two voices. Independently draw one of two ribbon sounds. All eight mixes share the healing cue. Body and strings run at 60 Hz, eyes and mouth at 30 Hz. The caster can smile while humming. With an open mouth, the smile waits until the voice ends at 3.73 s.

The eight current mixes for this healing spell still combine both layers. They will be split into separate files later.

**In combat.** Foreground obstacles fade to 18% opacity over 0.15 s. At six tiles the camera widens as needed. At four tiles the control frames at 0.70, 1.20, 2.10 and 2.95 s matched pixel for pixel.

**Rejected in review.** A thin gold wave traveling to the target read as a small creature instead of healing light. A dark, bass-heavy heal without treble sounded neither magical nor joyful to the author. A one-frame jump from gathering to sweeping broke the gesture.

**Evidence.** Show two different takes at normal speed in one video, a 12-frame sheet with timecodes, enlarged faces and a shortcut to replay or skip. Label separate views. A fixed camera showed the caster's smile while the main shot followed the recipient.
