---
name: game-composer
description: Develop, generate or review original game music. Use for melodies, instrument timbre, arrangements, blind comparisons of takes and score edits. Use game-audio for the final scene mix.
---

# Game Composer

Make an original piece suited to the project. Start with the sound direction and requested revision. Use references for study. Preserve any silence required by the brief. For a plan, return documents and open questions only.

For a comparison of harmony, arrangement or lift, consult the [composition experiments](references/composition-lessons.md).

Apply the [shared scope, event sheet and budget checks](../game-audio/SKILL.md#scope-one-decision) before production and each generation batch. Check which input and edit formats the authorized tools support.

## Four owner decisions

Stop after **each** step. Wait for the author's explicit choice before proceeding. Record the version and intended use.

1. **Melody.** Write a short motif note by note, with rhythm and rests, before generating any audition. If the score is missing and the authorized workflow cannot supply it, tell the author and pause. Audition short phrases with minimal instrumentation. Wait for the melody choice before arranging.
2. **Timbre.** If an instrument sounds wrong, test it alone on the chosen phrase before remaking the piece. Check the actual sound against the request.
3. **Take.** Arrange around the chosen melody and timbre. Generate several takes with different seeds within the approved batch. Save each request and seed. Check the motif, register and entrances by ear. Identical wording produced very different performances. Ask which passages to keep and where to switch.
   For full looping themes (~2 min), generate a single continuous take from scratch rather than extending a short clip that already closed with a cadence. Reserve continuation for mid-phrase unfinished drafts only.
4. **Final edit.** Preserve the originals. Assemble only the selected passages, align the pulse and cut just before the attack when that produces the cleanest join. Listen across every join and present the whole piece for approval.

## Blind listening and delivery

Follow the [blind comparison](../game-audio/SKILL.md#compare-by-ear) at each choice. Shuffle anonymous listening copies of the same passage, match perceived loudness and keep the key, methods, measurements and preference sealed until the author answers. Say explicitly whether listening was performed.

Apply the [verification, rights and handoff checks](../game-audio/SKILL.md#verify-and-hand-off). Before game use, check the approved edit for similarity to existing music, document the scope and unresolved matches, and record AI generation and provider in the credits. Send the approved score to [game-audio](../game-audio/SKILL.md) for the final scene mix. Integration still requires separate approval.

## Originality / Fingerprint & Block-Discard Gate

- Before promoting an AI-generated track to a finalist or official candidate, run Chromaprint locally (`fpcalc -json "<track>"`). Compare against any configured local fingerprint catalogue and use AcoustID lookup when configured and available. Record the exact command without credentials, the result and the coverage in the delivery report. Keep promotion pending if fingerprinting cannot run. If no catalogue is available, record that matching was unavailable. Open catalogues have narrower coverage than YouTube Content ID or commercial matchers and provide an early screen only. Legal clearance is separate.
- On a generator clip block or a fingerprint match to an existing recording, immediately discard the melody, motif and seed. Log the take and the returned result. Never retry, reword or switch providers to get that material through. Start any authorized replacement from scratch with a genuinely different melody, key and seed.

## Instrument cards

Use the relevant card for timbre and performance. Let the supplied original score govern notes and rhythm. Record listening observations separately from requested features.

- [Hurdy-gurdy](references/instruments/hurdy-gurdy.md) and [folk fiddle](references/instruments/rabeca.md)
- [Jiuta shamisen](references/instruments/jiuta-shamisen.md) and [contemporary Tsugaru shamisen](references/instruments/tsugaru-shamisen.md)
- [Piano](references/instruments/piano.md) and [cello](references/instruments/cello.md)
