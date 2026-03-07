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

## Service-specific patterns

### Gmail: inspect, search, and send deliberately

Inspect the schema before building message queries or using helper commands:

```bash
gws gmail --help
gws schema gmail.users.messages.list
gws gmail users messages list \
  --params '{"userId": "me", "q": "label:inbox newer_than:7d"}' \
  --format json
```

For common mailbox triage, the upstream helper command is useful:

```bash
gws gmail +triage --query 'label:inbox newer_than:7d'
```

Treat send flows as write operations and confirm recipients before execution:

```bash
gws gmail +send \
  --to team@example.com \
  --subject 'Weekly status' \
  --body 'Budget review is complete.'
```

### Drive: list, upload, and scope the target folder

```bash
gws schema drive.files.list
gws drive files list \
  --params '{"pageSize": 25, "q": "mimeType != \"application/vnd.google-apps.folder\""}' \
  --format json
```

```bash
gws drive +upload ./report.pdf --parent FOLDER_ID
```

If you need the raw API form instead of the helper command:

```bash
gws drive files create \
  --json '{"name": "report.pdf", "parents": ["FOLDER_ID"]}' \
  --upload ./report.pdf \
  --format json
```

### Docs: inspect the document and write with explicit intent

```bash
gws docs documents get --params '{"documentId": "DOC_ID"}' --format json
```

```bash
gws docs +write \
  --document DOC_ID \
  --text 'Quarterly review complete.'
```

For lower-level mutation control, inspect the batchUpdate schema first:

```bash
gws schema docs.documents.batchUpdate
gws docs documents batchUpdate \
  --params '{"documentId": "DOC_ID"}' \
  --json '{"requests": [{"insertText": {"location": {"index": 1}, "text": "Quarterly review complete."}}]}' \
  --format json
```

### Calendar: review availability before inserting events

```bash
gws calendar +agenda --calendar primary --days 7
```

```bash
gws schema calendar.events.insert
gws calendar events insert \
  --params '{"calendarId": "primary"}' \
  --json '{"summary": "Team sync", "start": {"dateTime": "2026-03-07T09:00:00Z"}, "end": {"dateTime": "2026-03-07T09:30:00Z"}}' \
  --format json
```

Use RFC3339 timestamps and confirm timezone expectations before creating events.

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
