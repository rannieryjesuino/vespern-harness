# Production harness

Use the shared instructions under `.agents/skills/` for the workflows listed below. Claude Code adapters live under `.claude/skills/`. Read the skill for the requested task and follow its links relative to that skill file.

Work within the requested scope. Confirm the task’s sources, version, approval stops and deliverables before changing anything. Use an independent copy for experiments. Obtain approval before spending money, uploading material, changing a design or moving past a stated approval stop.

Update the project's asset inventory in the same delivery whenever an in-scope asset is created, approved, replaced, integrated or removed. Record approval and actual integration separately. Record approval only after the project owner explicitly grants it.

Before creating a branch or worktree, fetch `main` from `origin` and use `origin/main` as the base.

Mute Godot runs started by agents and use `--headless` when no image is needed. For images, capture the viewport after the frame is drawn. Keep agent windows out of the foreground and preserve the user's focus. See the [Godot guide](.agents/skills/godot-gdscript/SKILL.md#capture).

For input or UI changes, follow the project's gamepad migration plan and run its input and UI regression checks.

For substantial work, report what ran, what you observed, what remains untested and the next decision. Identify the version and associated evidence. For editable Blender and engine scenes, assign one owner per instance.

Use [specialists on demand](docs/agent-roles.md) when independent work or review warrants delegation.

Some workflows need inputs from the reader’s own project, such as art direction, a scene, an approved portrait or source art. When a required source is unavailable, identify the gap and pause the affected step. Use the provided project revision when checking sources.

For Pathfinder 2e projects, always verify names, rules, and numbers at [Archives of Nethys](https://2e.aonprd.com), the sole authority for standard PF2e, before stating or implementing them, without relying on memory or other sites. Use the Remaster version, taking the name from its page when a legacy page also exists. Follow the game's house rules where they override standard PF2e and document each deviation.

Verify permission for third-party material and preserve applicable notices. Keep unpublished inputs, credentials and temporary exports out of Git.

| Task | Skill |
| --- | --- |
| Write or change GDScript, generate scenes by script, or run, check or capture Godot | [godot-gdscript](.agents/skills/godot-gdscript/SKILL.md) |
| Research precedents | [research-precedents](.agents/skills/research-precedents/SKILL.md) |
| Choose portrait expressions for dialogue | [choose-dialogue-portraits](.agents/skills/choose-dialogue-portraits/SKILL.md) |
| Animate with sprite sheets | [animate-sprites](.agents/skills/animate-sprites/SKILL.md) |
| Plan, produce or review game audio, including edits to approved effects | [game-audio](.agents/skills/game-audio/SKILL.md) |
| Develop original game music | [game-composer](.agents/skills/game-composer/SKILL.md) |
| Make, localize, join or verify vertical character videos | [make-vertical-video](.agents/skills/make-vertical-video/SKILL.md) |
| Run a visual proof | [visual-experiment](.agents/skills/visual-experiment/SKILL.md) |
| Design game screens, HUDs, menus and reusable UI components | [design-game-ui](.agents/skills/design-game-ui/SKILL.md) |
| Review visual material | [review-visuals](.agents/skills/review-visuals/SKILL.md) |
| Prepare views and cameras | [prepare-3d-references](.agents/skills/prepare-3d-references/SKILL.md) |
| Sculpt editable character geometry | [model-3d-character](.agents/skills/model-3d-character/SKILL.md) |
| Review a 3D model or export | [review-3d-model](.agents/skills/review-3d-model/SKILL.md) |
| Create or review a creature's combat sheet | [design-creature](.agents/skills/design-creature/SKILL.md) |
| Consult canon and distinguish approved facts from hypotheses | [consult-canon](.agents/skills/consult-canon/SKILL.md) |
| Define an original character, creature, equipment or environment | [create-visual-concept](.agents/skills/create-visual-concept/SKILL.md) |
| Apply the project's direction across art forms | [game-art-direction](.agents/skills/game-art-direction/SKILL.md) |
| Produce and animate block-style characters | [produce-block-style-3d](.agents/skills/produce-block-style-3d/SKILL.md) |
| Develop and diagnose 3D materials, light and ink | [shade-3d-character](.agents/skills/shade-3d-character/SKILL.md) |
