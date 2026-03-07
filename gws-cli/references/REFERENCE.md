# gws-cli Reference

This file is the technical companion to the repository documentation in
`README.md` and `docs/`. Keep it focused on execution details, not repository
marketing or contribution process.

## Installation

Preferred install path:

```bash
npm install -g @googleworkspace/cli
```

Alternative install paths supported upstream:

```bash
cargo install --git https://github.com/googleworkspace/cli --locked
nix run github:googleworkspace/cli
```

## Authentication choices

### Interactive local desktop

```bash
gws auth setup
gws auth login
```

### Minimal auth status check

```bash
gws auth status
```

### Service account

```bash
export GOOGLE_APPLICATION_CREDENTIALS=/path/to/key.json
gws auth status
```

### Manual OAuth for non-interactive environments

When `gws auth setup` cannot guide the user interactively, prefer one of these approaches:

- supply client ID and secret through environment variables expected by the CLI
- store the downloaded OAuth client file in the configuration path expected by `gws`
- rerun setup interactively on a workstation and export credentials for CI if policy allows it

Do not invent credential values or print secrets into logs.

## Service discovery

Use service help first:

```bash
gws drive --help
gws sheets --help
gws gmail --help
```

Use method schema second:

```bash
gws schema drive.files.list
gws schema docs.documents.batchUpdate
gws schema tasks.tasks.insert
```

## Core CLI syntax

```bash
gws <service> <resource> [sub-resource] <method> [flags]
```

Common flags:

- `--params '{"key":"value"}'` for path and query parameters
- `--json '{"key":"value"}'` for request bodies
- `--output ./file.bin` for binary downloads
- `--upload ./local.file` for uploads
- `--format json|table|yaml|csv` for response formatting
- `--page-all` for automatic pagination with NDJSON output
- `--page-limit <N>` and `--page-delay <MS>` to control pagination behavior
- `--dry-run` for local validation when supported by the CLI path

## Helper command examples

These helpers are implemented upstream and often reduce request complexity:

```bash
gws drive +upload ./report.pdf --parent FOLDER_ID
gws sheets +append --spreadsheet SHEET_ID --range Sheet1!A:C --values '["a","b","c"]'
gws sheets +read --spreadsheet SHEET_ID --range Sheet1!A:C
gws docs +write --document DOC_ID --text 'Hello, world!'
gws calendar +agenda --today
gws gmail +send --to user@example.com --subject 'Status' --body 'Ready'
```

Treat helper commands that modify state as write operations requiring user confirmation.

## Output handling

- Prefer `--format json` for agent workflows.
- Expect NDJSON, not a single JSON document, when `--page-all` is enabled.
- Use `--output` for binary media instead of trying to parse it inline.

## Safe operating checklist

1. Verify `gws` exists.
2. Verify auth state.
3. Inspect service help.
4. Inspect schema.
5. Build command with explicit `--params` and `--json`.
6. Confirm intent for state-changing commands.
7. Execute and inspect structured output.
