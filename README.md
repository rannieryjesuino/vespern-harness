# Vespern Harness

Vespern Harness is a read-only mirror of reusable production workflows developed in the private Vespern Tactics game repository. The workflows are maintained as separate, generic public versions.

## Use it in your project

Start with [AGENTS.md](AGENTS.md), or open the relevant skill in [the shared library](.agents/skills/). `CLAUDE.md` and `GEMINI.md` point their agents to the same workflows. The adapters under `.claude/skills/` load the shared skills for Claude Code. To reuse a skill, copy its directory and the shared skills it links to. Keep references and scripts beside the skill that uses them.
See [specialists on demand](docs/agent-roles.md) for role responsibilities, delegation rules and a sample brief.

The 15 skills cover research, canon, visual concepts, art direction, dialogue portraits, game audio, music, sprite animation, visual experiments, visual review, 3D references, modeling, materials, model review and block-style 3D production. Bring your own canon, art direction, approved references, scenes and renderer settings. The calibration example generates its own images. The model comparator includes a synthetic test and requires Windows and PowerShell 7.4 or later.

Game assets and rules, unpublished designs, story, audio, private prompts, production records and private Git history stay in the source repository. External resources named in the guides retain their own terms.

The included public versions are available under the [MIT License](LICENSE).
