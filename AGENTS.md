# Production harness

Use the shared instructions under `.agents/skills/` for the workflows listed below. Claude Code adapters live under `.claude/skills/`. Read the skill for the requested task and follow its links relative to that skill file.

Read the project README and task specifications. Confirm the working branch, sources, version, approval stops and deliverables. Follow the project's language and localization conventions. Use an independent copy for experiments. Obtain approval before spending money, uploading material, making significant architectural changes, changing the design or moving past a stated approval stop.

Before describing or depicting a new or revised character, including an NPC or variant, consult the visual guide for their origin and inspect the relevant approved images. Record the sources and how the design expresses culture beyond color. Flag missing inputs before defining the appearance. Obtain separate approvals for the concept, visual identity and technique. Complete the visual proof before implementing that work in the game.

Update the project's asset inventory in the same delivery whenever an in-scope asset is created, approved, replaced, integrated or removed. Record approval and actual integration separately. Record approval only after the project owner explicitly grants it.

Before creating a branch or worktree, fetch `main` from `origin` and use `origin/main` as the base.

Use the project's silent launcher for agent-started Godot runs when provided. Keep audio muted, use `--headless` when no image is needed and capture images from the viewport. Use a secondary window only for physical interaction or capture that requires one. Preserve normal audio and window behavior in the owner's shortcuts. See the [Godot guide](.agents/skills/godot-gdscript/SKILL.md#capture).

For input or UI changes, follow the project's gamepad migration plan and run its input and UI regression checks.

For substantial work, read the relevant handoff and check Git and prior decisions before resuming. Leave a record of what ran, what you observed, what remains untested and the next decision. Identify the version and use fresh results. For editable Blender and engine scenes, assign one owner per instance.

Use [specialists on demand](docs/agent-roles.md) when independent work or review warrants delegation.

Some workflows need inputs from the reader’s own project, such as art direction, a scene, an approved portrait or source art. When a required source is unavailable, identify the gap and pause the affected step. Use the pinned revision for comparisons. Distinguish setting canon, game adaptation and unapproved hypotheses.

When comparing approaches or planning experiments, check project precedents and distinguish evidence from hypotheses that need testing. Routine adjustments and settled decisions can proceed directly. Before creating or changing the harness, present the problem, proposed change and evaluation method. Consult the harness history and obtain explicit owner approval for each change.

For Pathfinder 2e projects, always verify names, rules, and numbers at [Archives of Nethys](https://2e.aonprd.com), the sole authority for standard PF2e, before stating or implementing them, without relying on memory or other sites. Use the Remaster version, taking the name from its page when a legacy page also exists. Follow the game's house rules where they override standard PF2e and document each deviation.

Verify permission for use and redistribution before incorporating third-party material. Preserve applicable notices and ORC terms where they apply. Check the project's explicit license scope for tooling, content and new files. Obtain owner approval before changing that scope. Keep unpublished inputs, credentials and temporary exports out of Git.

Before changing combat rules or character sheets, consult the project's approved house rules. Open proposals carry no binding authority.

## Character animation

Use [animate-3d](.agents/skills/animate-3d/SKILL.md) for rigs, reusable clips, combat motion, facial cues and dialogue shots. Humanoid acting is data on `humanoid_v1`. Never script joint rotations for performances. Only designated nonliving creatures may use sparse procedural motion. Test on the permanent stage. Never commit or mirror Mixamo assets or derivatives.

For new or changed action poses, research the gesture against origin and equipment. Show static keys and wait for explicit author approval before animating. Batch routine reuse on the stage. Follow the [approval stops](.agents/skills/animate-3d/SKILL.md#verify-and-stop) for custom actions. Only an explicit author waiver applies, including in delegated work and `/goal`. Keep the approved 2D sprite workflow separate.

For authorized 3D proofs, follow the project's production protocol and the [three model approvals](.agents/skills/produce-block-style-3d/SKILL.md#mandatory-approvals) for each new character or variant before starting motion work. Obtain the author's review before changing an approved sprite pipeline.

## Skills by task

| Task | Skill |
| --- | --- |
| Write or change GDScript, generate scenes by script, or run, check or capture Godot | [godot-gdscript](.agents/skills/godot-gdscript/SKILL.md) |
| Research precedents | [research-precedents](.agents/skills/research-precedents/SKILL.md) |
| Choose portrait expressions for dialogue | [choose-dialogue-portraits](.agents/skills/choose-dialogue-portraits/SKILL.md) |
| Rig or animate 3D actors, stage clips or direct cutscenes | [animate-3d](.agents/skills/animate-3d/SKILL.md) |
| Animate with sprite sheets | [animate-sprites](.agents/skills/animate-sprites/SKILL.md) |
| Plan, produce or review game audio, including edits to approved effects | [game-audio](.agents/skills/game-audio/SKILL.md) |
| Develop original game music | [game-composer](.agents/skills/game-composer/SKILL.md) |
| Make, localize, join or verify vertical character videos | [make-vertical-video](.agents/skills/make-vertical-video/SKILL.md) |
| Run a visual proof | [visual-experiment](.agents/skills/visual-experiment/SKILL.md) |
| Design game screens, HUDs, menus and reusable UI components | [design-game-ui](.agents/skills/design-game-ui/SKILL.md) |
| Review visual material | [review-visuals](.agents/skills/review-visuals/SKILL.md) |
| Create or review a creature's combat sheet | [design-creature](.agents/skills/design-creature/SKILL.md) |
| Consult canon and distinguish approved facts from hypotheses | [consult-canon](.agents/skills/consult-canon/SKILL.md) |
| Define an original character, creature, equipment or environment | [create-visual-concept](.agents/skills/create-visual-concept/SKILL.md) |
| Apply the project's direction across art forms | [game-art-direction](.agents/skills/game-art-direction/SKILL.md) |
| Prepare views, build and shade block-style models, review exports | [produce-block-style-3d](.agents/skills/produce-block-style-3d/SKILL.md) |
