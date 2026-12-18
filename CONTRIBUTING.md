# Contributing to agent-hard-way

Bug fixes, test improvements, and documentation clarifications are welcome!

## Verification

Before submitting a PR, verify all Go chapters and the Python verifier subproject pass locally:

```bash
make verify
```

Never commit API keys, model endpoints with credentials, or private training runs.
