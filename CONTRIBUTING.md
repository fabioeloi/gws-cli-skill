# Contributing

## Scope

Keep this repository focused on one skill: helping agents operate the Google Workspace CLI safely and effectively.

Changes are in scope when they improve one of these areas:

- installation guidance
- authentication guidance
- command discovery and schema inspection
- safety guardrails for write operations
- compatibility with skills-compatible agents

## Development workflow

1. Create a branch for the change.
2. Update the skill or supporting files.
3. Run local validation.
4. Open a pull request with a concise summary and test notes.

## Local validation

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install git+https://github.com/agentskills/agentskills.git#subdirectory=skills-ref
skills-ref validate gws-cli
find . -name '*.md' -not -path './.specstory/*' -not -path './.venv/*' -print0 | xargs -0 npx markdownlint-cli@0.44.0
```

## Authoring guidelines

- Keep `gws-cli/SKILL.md` direct and procedural.
- Keep `README.md` focused on onboarding and repository discovery.
- Keep `docs/*.md` short, human-readable, and non-duplicative.
- Prefer stable upstream command patterns taken from `googleworkspace/cli` documentation.
- Do not embed secrets, refresh tokens, client secrets, or tenant-specific identifiers.
- When documenting write or delete flows, explicitly require user confirmation.
- Keep references short enough that an agent can load them on demand.

## Pull request checklist

- `skills-ref validate gws-cli` passes.
- Markdown lint passes.
- Examples use valid `gws` command syntax.
- Safety notes remain intact for write operations.
