---
name: choose-dialogue-portraits
description: Choose the portrait emotion for each line of a cutscene or bark and get the author's approval before wiring it into the game. Use when adding, rewriting or remapping dialogue with portraits.
---

# Choose dialogue portraits

Propose one emotion per speech bubble. The author approves the map before any script or data changes.

## Choose

1. Read the whole scene, the character sheet and any voice direction. Judge the line in context, never by keywords.
2. Name the speaker's intent in a few words: what they want from the listener, and what they hide.
3. Pick the key that shows what the face would reveal. When words and feeling disagree, follow the face: irony can smile, and grief can stay neutral.
4. Use `neutral` when the line is informative, guarded or ambiguous. Do not force an emotion on every line.
5. Read the sequence. Change the face when the intent changes, and repeat it when the beat holds. Flag any repetition or abrupt jump.

| Key | Use for |
| --- | --- |
| `neutral` | Information, restraint, silence, dry humor |
| `smile` | Warmth, relief, irony toward an ally |
| `alert` | Surprise, apprehension, urgent command |
| `sad` | Longing, loss, regret |
| `angry` | Threat, contempt, lost patience |

The same key reads differently on each character. Check the approved portrait. If no key fits, use `neutral` and list the gap. Never generate a new variant without approval.

## Propose and stop

Show the author this table in playback order, using the project's review language.

| ID | Speaker | Line | Emotion | Why | Alternative |
| --- | --- | --- | --- | --- | --- |

Fill in the alternative only for doubtful lines, and summarize those in a short list before the table. Include a sheet with each line beside its portrait at in-game size.

**Stop for the author's explicit approval of the map**, including in `/goal` and delegated work. A new or rewritten line needs approval for that line and a check of its neighbors.

## After approval

Wire only the approved map, with `neutral` as the fallback. Record it beside the scene. Show a video, or one frame per line, from the running game.
