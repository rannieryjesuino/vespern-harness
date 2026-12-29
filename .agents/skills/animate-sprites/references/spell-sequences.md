# Spell sequences

Reserve the full sequence for spells cast from slots and for focus spells. Keep other actions short. For approved timings and rejected attempts, see the [worked examples](spell-examples.md).

**Author** marks the author's decisions. **Observed** marks a cause seen in one case and still treated as a working hypothesis.

## Five beats

Every full sequence tells the same story. The player should be able to name each beat with the sound off.

| Beat | Do | Avoid |
| --- | --- | --- |
| **Gather** | Bring the camera close by about 0.85 s. Light visibly converges on the caster or drains away. Harm and weaken casts can open with a neutral instrument phrase. | Moving toward the target before the camera has arrived. A close shot with no energy in it felt empty beside the approved healing spell. |
| **Hold** | Pause briefly on the caster, tense, with eyes on the target. Give this beat one memorable detail, such as a glint in the caster's visible eye. | Going from gather to release in one frame. |
| **Release** | One clear gesture lets go of the gathered energy. The instrument attack lands on it and reveals the spell family. | An effect that starts without a gesture. |
| **Travel and impact** | The camera follows the effect without a cut. Leave a short gap before impact. Everyone affected reacts together and the result appears with the hit. | Resolving targets one at a time in an area spell, which repeats the wait for every recipient. |
| **Aftermath** | Let the effect dissolve, the pose settle and the sound tail finish. | Cutting the tail or snapping back to guard. |

For area spells, frame the group under one large effect. Use a common sequence for the camera, title, sound cues, results and return to play.

## Design by family, color by spell

- **Author.** The gather shape, body, voice and instrument belong to the caster's spell family (care, harm or weaken). Reuse that performance within the family. The effect, its color and its sound belong to the spell and are the same for every caster. Anchor the effect to the gesture and the targets.
- Each family needs a distinct silhouette. One approved set:

| Family | Gather | Release | Voice |
| --- | --- | --- | --- |
| Care | Soft curved threads converge | Round ring, then ribbons | Sung or hummed |
| Harm | Straight fast streaks compress into one point | Sharp arc toward the target | Short spoken syllables with real effort |
| Weaken | Light drains away, shadows crawl to the feet | Ring sinks and runs along the floor | Low, quiet spoken syllables |

- **Author.** Check what a shape or color reminds people of before animating it. Green can mean healing. Respect reserved colors, such as lilac for corruption, and record any approved exception.

### Other casters

- **Author.** A caster's performance, instrument phrases and voice belong to that character. Another playable caster gets their own casting animation and sound.
- The five beats and the shared spell effects still apply to every caster.

## Body and face

- **Author.** Tell the action with arms, torso, head and props. Voxel hands cannot carry a gesture that depends on fingers. Read plucking through the forearm and vibrating strings.
- **Author.** Define eyes, brows and mouth at every beat, for caster and recipient. Match the mouth to each voice take.
- **Author.** The gesture points at the target. Mirror the caster for targets at the sides and orbit the camera slightly for targets in front or behind. Effects follow the mirror.

## Sound

- **Author, one caster only.** Open harm and weaken with one of three neutral instrument phrases, drawn at random without repeating the last. It must not give the family away. The healing spell keeps its own approved opening.
- Keep caster sound and spell sound in separate files. The healing example's eight mixes cannot be split with an identical result, so they stay combined. Delay voice, mouth, effect, impact and number together when timing changes. Never stretch an approved recording.
- **Observed.** Forceful speech came from one request per line, a source take that was already projected, and a physical description of the effort. Words such as "natural" or "conversational" weakened it. Stress on one syllable was not enough.

## Light and color

Dim the surroundings, keep only participants in full color and let the effect light the ground along its path. Keep the body of the effect saturated at medium value. Save near-white for peak accents. Use no full-screen flashes and at most three flashes in any second. Ease the camera without shake. Check every frame for trails or glints crossing the recipient's eyes.

## Approval order

**For a character with an approved model, stop at the [three approvals](../SKILL.md#design-the-action).** Stages 1 and 2 plus the intended sound form the direction stop. The sounds in stage 3 are the second stop. The combined proof, integrated on a branch, is the third. For a new character, stop for explicit author approval after each stage. Lock approved work. If motion reveals a defect, show the frames and explain the impact. Ask before changing the approved design.

1. **Script and timing.** Decide which actions qualify, the duration and what the player should notice at each beat. Step through references frame by frame. Use the source frame rate to time preparation, release, travel, impact and recovery. Measure overlaps and gaps. Separate those observations from the proposed timing.
2. **Key poses.** Follow the [action brief, blocking and expression rules](../SKILL.md#design-the-action). Show the caster's gesture and the recipients' reactions without effects.
3. **Body, mouth and sound.** Animate continuously between approved poses. Measure hand, prop and head displacement frame by frame and inspect sudden jumps. In parallel, follow [game audio](../../game-audio/SKILL.md#scope-one-decision) for authorized sound sketches. Match pixel art mouth shapes to each take of invented syllables or humming. Never use real words. Obtain approval of the sounds and check the motion against the approved poses.
4. **Effect stills.** Show origin, path and peak in the actual game scene with the approved poses. Include the tactical view and enlarged reaction. Fix silhouettes, lighting and overlaps while changes are cheap, before animating the effect.
5. **Combined proof.** Animate the approved shapes and play all layers together outside combat. Align the sound attack with the gesture and its brightest accent with the visual peak and result number. Compare spectra over matching passages of the proof and the author's reference. Report what you measured and leave the listening decision to the author.

**Combat comes last.** Integrate on a branch before the third stop. Merging requires the author's approval. Allow skipping throughout. Test skipping before, at and after impact, repeated input and natural completion. Apply the result exactly once. Cancel pending cues, fade audio and restore the tactical view, lighting and poses.

- Fade units and scenery that obscure the caster, recipients or effect until nearly transparent. Restore their opacity when they clear the view, the sequence ends or the player skips.
- Pull back only as far as needed to fit caster and target together. Preserve the exact framing at distances that already fit.
- Prepare shaders, materials and sounds before the first cast. Compare frame times during the first cast with idle combat in a real window under the same settings, and with the previous version. Report the difference even when tests pass.
- Test a target facing away, a target at maximum range, a self-cast and a fallen target from all four camera directions.
- Where a ribbon wraps around a character, check each turn in projection. Taper the ribbon there to avoid a straight edge.

## Before showing motion to the author

- Watch at normal speed, then inspect the frames around gather, hold, release and impact.
- Compare against an approved sequence side by side. Ask which beat is missing.
- Confirm the result number stays readable for its full time and belongs to the right target.
- Test skipping during gather and hold, not only after release.
- Show two different takes at normal speed in one video, a 12-frame sheet with timecodes, enlarged faces and a shortcut to replay or skip. Label separate views. In the healing example, a fixed camera showed the caster's smile while the main shot followed the recipient.
