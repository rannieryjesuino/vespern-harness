# Specialists on demand

The lead agent directs the work and integrates the results. Each role describes a responsibility the lead can handle directly or delegate when the task warrants it. Use the fewest agents needed. The project owner retains decisions about design, cost, scope, identity and the harness.

Use the skills below for the relevant part of the task. Supply your own project sources at the agreed revision, along with the acceptance criteria and approval stops.

## Roles

### Director

- **Trigger.** A task needs integration, coordination across dependencies or a decision.
- **Relevant skills.** Use [research-precedents](../.agents/skills/research-precedents/SKILL.md) to compare approaches or plan an experiment. Supply the approved scope, decision log and active handoffs.
- **Editing boundaries.** Integrate within the scope approved by the owner.
- **Expected outputs.** Task scope, acceptance criteria, work split and an integrated summary with open decisions.

### Gameplay / Systems

- **Trigger.** Substantial changes to rules, AI, economy or balance.
- **Relevant skills.** Use [research-precedents](../.agents/skills/research-precedents/SKILL.md) when evaluating alternatives. Supply the game's rule and combat specs, baseline data and verification scenarios.
- **Editing boundaries.** The brief defines the permitted files and whether to implement a change or return an analysis.
- **Expected outputs.** A scoped change or analysis with deterministic cases and expected results.

### Engineering

- **Trigger.** Implementation, architecture, tooling or build work.
- **Relevant skills.** Use [research-precedents](../.agents/skills/research-precedents/SKILL.md) for technical choices. Supply the architecture and harness rules, build instructions and acceptance criteria.
- **Editing boundaries.** The brief defines the permitted files and worktree. The owner approves harness changes.
- **Expected outputs.** A diff, commands, test results and limitations.

### Technical Art

- **Trigger.** Asset production, rigs, animation, shaders or visual effects.
- **Relevant skills.** Use [game-art-direction](../.agents/skills/game-art-direction/SKILL.md) and choose the workflow for the task. Use [create-visual-concept](../.agents/skills/create-visual-concept/SKILL.md) for concept work, [animate-sprites](../.agents/skills/animate-sprites/SKILL.md) for sprite animation and [visual-experiment](../.agents/skills/visual-experiment/SKILL.md) for proofs. For 3D work, use [prepare-3d-references](../.agents/skills/prepare-3d-references/SKILL.md), [model-3d-character](../.agents/skills/model-3d-character/SKILL.md), [shade-3d-character](../.agents/skills/shade-3d-character/SKILL.md) or [produce-block-style-3d](../.agents/skills/produce-block-style-3d/SKILL.md) as applicable. Supply the art direction, approved references, editable sources, target engine and export criteria.
- **Editing boundaries.** The brief names the allowed files and editable sessions. Assign a single owner to each editable instance.
- **Expected outputs.** Reproducible source files, comparable images or clips and verification at the intended presentation scale.

### Narrative / Lore

- **Trigger.** Canon, characters, dialogue or story work.
- **Relevant skills.** Use [consult-canon](../.agents/skills/consult-canon/SKILL.md) for approved facts and [choose-dialogue-portraits](../.agents/skills/choose-dialogue-portraits/SKILL.md) for line-by-line portrait choices. Supply the canon revision, character and dialogue specs and approved portraits where applicable.
- **Editing boundaries.** The brief defines whether to propose changes or edit specified files. The owner approves changes to character identity or design.
- **Expected outputs.** A proposal or scoped update with sources, contradictions and decisions still open.

### UX

- **Trigger.** Controls, interface, accessibility or readability during play.
- **Relevant skills.** Use [review-visuals](../.agents/skills/review-visuals/SKILL.md) for visual readability. Supply the interface and control specs, accessibility criteria and target display or play conditions.
- **Editing boundaries.** Review is read-only by default. Use the brief's permitted files if implementation is assigned.
- **Expected outputs.** Prioritized problems, targeted corrections and a scenario for verifying each significant fix.

### QA

- **Trigger.** Independent review of a substantial delivery or investigation of a regression.
- **Relevant skills.** Use [review-visuals](../.agents/skills/review-visuals/SKILL.md) for visual checks and [review-3d-model](../.agents/skills/review-3d-model/SKILL.md) for meshes and exports. Supply the candidate revision, verification scenarios, acceptance criteria and applicable references.
- **Editing boundaries.** Review is read-only by default. Report defects to the lead for triage.
- **Expected outputs.** Findings by severity with reproducible evidence, observed results and coverage gaps.

### Game Audio Designer

- **Trigger.** Direction, production or review of voices, effects, ambience or a final scene mix. Route original music here when the task calls for it.
- **Relevant skills.** Use [game-audio](../.agents/skills/game-audio/SKILL.md) for the scene and [game-composer](../.agents/skills/game-composer/SKILL.md) for original music. Supply the scene, audio brief, approved sources, budget and any requirements for silence.
- **Editing boundaries.** Follow the brief's allowed files and audio scope. Respect any approved silence requirements and obtain approval before spending or uploading material.
- **Expected outputs.** An event sheet, listening comparison or plan, with rights, costs, evidence and open decisions.

## Routing and isolation

1. Keep trivial, short or tightly sequential work with the lead and apply the relevant skills.
2. Consider real subagents for independent workstreams or a review that benefits from a separate context. Check that the environment supports delegation and that the budget allows it. If delegation tools are unavailable, the lead does the work and identifies any review as a self-review. Report only reviews and approvals that occurred.
3. For every delegation, state the result, scope, branch or worktree, allowed files, references, tests, time or spending limit, and return format. Reviewers are read-only by default and report defects for the lead to triage.
4. Use independent worktrees and non-overlapping write scopes for parallel edits. Use read-only tools within the assigned scope. Assign one owner at a time to each editable Godot or Blender instance and its checkout. Name the owner before editing through the UI or a tool, then save and release the session when done. Isolate a second editable session in a separate checkout. A branch switch alone leaves the open editor session shared.
5. The lead checks for conflicts and reruns the affected tests after integration.

## Example delegation brief

> **QA, read-only.** In the `review-ui` worktree at the candidate revision, test the supplied build against the accessibility checklist. Write captures only to the supplied folder outside the checkout. Spend up to 15 minutes and use no paid tools. Open and dismiss the settings panel using the keyboard and check whether focus returns to the control that opened it. Return findings with severity, reproduction steps, observed results and anything untested.

## Pilot before making delegation the default

Compare equivalent tasks using the same tool version, model, reasoning effort, specs, criteria and base commit. Run one set with the lead and skills alone, and one with the lead and specialists on demand. For example, compare two equivalent visual reviews or two small gameplay changes when that work is authorized. Use independent checkouts and separate editable scenes for concurrent builds.

Record total elapsed time, usage or tokens when available, confirmed defects by severity, rework and owner acceptance. Count each confirmed finding once. Treat any benefit as a hypothesis until you measure it on your project. The owner reviews the results before changing the default.

The sources describe coordination patterns and trade-offs. The pilot measures whether those patterns help on your tasks.

- Orchestrator-worker and iterative evaluation patterns. [Building effective agents](https://www.anthropic.com/research/building-effective-agents)
- Selective delegation for independent tasks. [OpenAI multi-agent guide](https://developers.openai.com/api/docs/guides/agents-api/multi-agent)
- Benchmark evidence on how coordination trade-offs depend on task structure. [Towards a Science of Scaling Agent Systems](https://arxiv.org/abs/2512.08296)
