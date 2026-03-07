# Documentation Architecture

## Repository intent

This repository is not a fork of `googleworkspace/cli` and is not trying to
replace the upstream skill catalog. It is a focused packaging layer around one
portable skill: `gws-cli`.

## Documentation boundaries

| File or area | Responsibility |
|--------------|----------------|
| `README.md` | Public landing page, onboarding, examples, and navigation |
| `gws-cli/SKILL.md` | Operational instructions loaded by compatible agents |
| `gws-cli/references/REFERENCE.md` | Technical reference used when deeper detail is needed |
| `docs/*.md` | Human-oriented repository documentation |
| `CONTRIBUTING.md` | Change process and contribution rules |
| `SECURITY.md` | Security reporting and secret-handling policy |
| `CHANGELOG.md` | Notable public changes over time |

## Design decisions

### Keep the skill spec strict

The repository uses the Agent Skills standard for `gws-cli/SKILL.md` and avoids
custom frontmatter fields that may break `skills-ref` validation.

### Separate onboarding from operational detail

The README should explain what the project is and how to get started. Deep
technical detail belongs in the reference file and the `docs/` pages.

### Prefer upstream truth for commands

Command syntax should be derived from the upstream repository and live CLI help,
not invented locally.
