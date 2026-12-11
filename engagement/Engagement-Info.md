# Engagement Inputs

> Minimal human-readable input. Complete the target, credential references, roles, and any engagement-specific notes. The OMP harness mediates MCP connections; the LLM builds the operational state from these files, OMP-reported MCP capabilities, the current application, and the resource bank before testing.

## Target and tooling

| Field | Value |
|---|---|
| Primary application URL | `https://EDIT_ME/` |
| Additional approved hosts or paths (optional) | `None` |
| Exclusions (optional) | `None` |
| OMP harness and MCP mediation | `Required; OMP provides and mediates MCP connections` |
| MCP connection status/notes | `At startup, instruct OMP to check Burp MCP and Firefox MCP and report exposed capabilities` |

OMP is responsible for MCP connection setup and mediation. Use Burp MCP and Firefox MCP through OMP; do not configure or open parallel direct MCP connections. Record the startup check and any unavailable capability in `plans/Operational-State.md`.

## Credentials and roles

Credential references belong in `Roles-and-Credentials.md`. Store passwords, tokens, and API keys only in ignored `private/` storage or a password manager.

## Test data and cleanup

| Field | Value |
|---|---|
| Test accounts or disposable data (optional) | `None` |
| Cleanup instructions (optional) | `None` |
| Application-specific notes (optional) | `None` |

## Testing defaults

This template assumes an extensive authorized web-application assessment. Test all supplied roles, endpoints, methods, inputs, workflows, and valid instances of each applicable finding. Do not run denial-of-service or unbounded load testing; rate-limit testing must remain bounded and separately identified.

## Free-form engagement notes

Add any useful context here. The field is intentionally open-ended and may be brief or detailed.
