# Production Harness

This read-only mirror contains reusable workflows for game production.

## Use it in your project

Start with [AGENTS.md](AGENTS.md), or open the relevant skill in [the shared library](.agents/skills/). `CLAUDE.md` and `GEMINI.md` point their agents to the same workflows. The adapters under `.claude/skills/` load the shared skills for Claude Code. To reuse a skill, copy its directory and the shared skills it links to. Keep references and scripts beside the skill that uses them.
See [specialists on demand](docs/agent-roles.md) for role responsibilities, delegation rules and a sample brief.

Use [block-style 3D production](.agents/skills/produce-block-style-3d/SKILL.md) for reference views and static models. Use [3D animation](.agents/skills/animate-3d/SKILL.md) for rigs, motion and stage review. The [2D sprite workflow](.agents/skills/animate-sprites/SKILL.md) keeps its own tools and approval stops.

Bring your own canon, art direction, approved references, scenes and renderer settings. The calibration example generates its own images. The model comparator includes a synthetic test and requires Windows and PowerShell 7.4 or later.

Game assets and rules, unpublished designs, story, audio, private prompts, production records and private Git history stay in the source repository. External resources named in the guides retain their own terms.

The included public versions are available under the [MIT License](LICENSE).
