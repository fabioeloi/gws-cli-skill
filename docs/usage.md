# Usage Guide

## Goal

This repository is designed around one operational rule: agents should build
Google Workspace commands from the real `gws` command surface instead of
guessing API syntax.

## Recommended workflow

1. Verify that `gws` is installed.
2. Check `gws auth status`.
3. Inspect `gws <service> --help`.
4. Inspect `gws schema <service.resource.method>`.
5. Build the command with explicit `--params` and `--json`.
6. Confirm any write operation before execution.
7. Prefer `--format json` unless the user wants a human-oriented format.

## Common command patterns

### Read-only listing

```bash
gws drive files list --params '{"pageSize": 10}' --format json
```

### Read a specific resource

```bash
gws gmail users messages get \
  --params '{"userId": "me", "id": "MESSAGE_ID"}' \
  --format json
```

### Create a resource

```bash
gws sheets spreadsheets create \
  --json '{"properties": {"title": "Q1 Budget"}}' \
  --format json
```

### Upload a file

```bash
gws drive files create \
  --json '{"name": "report.pdf"}' \
  --upload ./report.pdf
```

### Download media content

```bash
gws drive files get \
  --params '{"fileId": "FILE_ID", "alt": "media"}' \
  --output ./download.bin
```

## Output conventions

- Use `--format json` for structured agent workflows.
- Expect NDJSON when `--page-all` is used.
- Use `--output` for binary content instead of piping it through text parsing.

## Write-operation guardrails

Treat the following as state-changing commands that require explicit
confirmation:

- `create`
- `insert`
- `update`
- `patch`
- `delete`
- helper commands such as `+upload`, `+append`, `+send`, and `+write`

## Related references

- [../gws-cli/SKILL.md](../gws-cli/SKILL.md)
- [../gws-cli/references/REFERENCE.md](../gws-cli/references/REFERENCE.md)
- [authentication.md](authentication.md)
