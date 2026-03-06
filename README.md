# gws-cli-skill

Open source Agent Skill for using the Google Workspace CLI (`gws`) from skills-compatible agents.

This repository packages a focused skill, [gws-cli](gws-cli/SKILL.md), that teaches an agent how to install, authenticate, inspect, and safely execute commands from [googleworkspace/cli](https://github.com/googleworkspace/cli).

## Why this skill exists

The upstream project ships a large catalog of generated skills. This repository provides a smaller, portable entry point for teams that want one curated skill with:

- safe operational guidance for read and write commands
- a consistent discovery workflow using `gws schema`
- practical authentication patterns for local, CI, and service-account usage
- validation and CI suitable for public distribution on skills ecosystems such as skills.sh

## Install

Install from GitHub with the skills CLI:

```bash
npx skills add fabioeloi/gws-cli-skill
```

If your client prefers direct repository URLs:

```bash
npx skills add https://github.com/fabioeloi/gws-cli-skill
```

## Skill layout

```text
gws-cli/
├── SKILL.md
├── references/
│   └── REFERENCE.md
└── scripts/
    └── check-prereqs.sh
```

## Prerequisites

- `gws` installed and available on `PATH`
- network access to Google APIs
- a Google Workspace or Google Cloud authentication flow that matches the task

Install the CLI:

```bash
npm install -g @googleworkspace/cli
```

## Local validation

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install git+https://github.com/agentskills/agentskills.git#subdirectory=skills-ref
skills-ref validate gws-cli
npx markdownlint-cli@0.44.0 README.md CONTRIBUTING.md SECURITY.md CODE_OF_CONDUCT.md gws-cli/**/*.md
```

## Publishing notes

skills.sh documents discovery and installation through the `skills` CLI. In practice, making the repository public and installing it with `npx skills add` is the distribution path that makes the skill consumable by compatible agents.

## License

MIT. See [LICENSE](LICENSE).
