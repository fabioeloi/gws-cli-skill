# Publishing Guide

## Distribution model

This repository is published as a public GitHub repository and is intended to be
consumed through the `skills` CLI.

Primary install path:

```bash
npx skills add fabioeloi/gws-cli-skill
```

Equivalent URL-based install path:

```bash
npx skills add https://github.com/fabioeloi/gws-cli-skill
```

## What makes the repository publishable

- A valid `gws-cli/SKILL.md`
- Public GitHub hosting
- OSS repository files such as `LICENSE`, `README.md`, `CONTRIBUTING.md`, and
  `SECURITY.md`
- CI that validates the skill and lints Markdown

## Validation before publishing updates

```bash
. .venv/bin/activate
skills-ref validate gws-cli
find . -name '*.md' -not -path './.specstory/*' -not -path './.venv/*' -print0 | xargs -0 npx markdownlint-cli@0.44.0
```

## skills.sh indexing note

The `skills` ecosystem resolves the repository correctly through the CLI once
the repo is public. The public skills.sh page may appear later depending on the
indexing cycle of the service.

Latest recheck on 2026-03-06:

- GitHub repository: public and reachable
- skills.sh public listing: still returning 404 at the time of verification
- Recommended fallback: install directly from GitHub if the public listing has
  not appeared yet

Fallback install command:

```bash
npx skills add https://github.com/fabioeloi/gws-cli-skill
```

## Maintenance expectations

- Keep the skill focused on one capability.
- Avoid adding non-standard frontmatter fields to `gws-cli/SKILL.md`.
- Keep examples aligned with the upstream `googleworkspace/cli` project.
