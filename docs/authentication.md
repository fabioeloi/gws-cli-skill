# Authentication Guide

## Principle

Choose the lightest authentication flow that satisfies the task. Do not invent
credentials, do not print secrets, and do not keep retrying commands blindly if
auth is missing.

## Local interactive setup

```bash
gws auth setup
gws auth login
gws auth status
```

Use this for a developer workstation where a browser flow is available.

## Service account

```bash
export GOOGLE_APPLICATION_CREDENTIALS=/path/to/key.json
gws auth status
```

Use this for server-to-server tasks where the target API supports service
accounts and the required access model is already configured.

## CI or headless environments

Preferred approaches:

- exported credentials handled by the environment
- service-account based execution
- a previously approved manual OAuth bootstrap process

Avoid copying secrets into repository files, chat output, logs, or issues.

## Manual OAuth fallback

If `gws auth setup` cannot complete interactively, use the upstream documented
manual OAuth flow instead of ad hoc environment variables or guessed filenames.

## Verification checklist

1. Run `gws auth status`.
2. Confirm the identity or credential source in use.
3. Confirm that the selected auth model matches the target Google API.
4. Only then execute the actual business command.

## Related references

- [usage.md](usage.md)
- [../gws-cli/references/REFERENCE.md](../gws-cli/references/REFERENCE.md)
