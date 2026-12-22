# Lexicite plugin for Claude Code

Verbatim, source-linked legal data from [Lexicite](https://lexicite.com) as Claude Code skills and a remote MCP server (`https://mcp.lexicite.com/mcp`). Nothing runs locally.

```text
/plugin marketplace add fall-development-rob/lexicite-plugin
/plugin install lexicite@lexicite
```

> The repository is private at the time of writing; see ADR-0031 before pointing customers at this command.

Then run `/mcp`, choose the `lexicite` server (listed as a plugin server) and sign in. Claude Code runs the OAuth flow (ADR-0029); you approve on app.lexicite.com.

## Contents

| Path | What |
|---|---|
| `.mcp.json` | HTTP MCP server `lexicite` at the production URL. No credentials. |
| `skills/bad-faith-research` | US state insurance bad-faith statutes and cases |
| `skills/regulatory-lookup` | EU, UK, US federal and offshore regulation |
| `skills/verbatim-citation` | Citation checks and verbatim quoting |
| `skills/licence-and-tiers` | Plan limits and the `commercialUse` caveat |
| `commands/cite.md` | `/lexicite:cite <citation or quote>` |

## API key instead of OAuth

OAuth is the default. To use an `lx_…` key (for example with `claude -p`, which cannot run the OAuth flow), add the server yourself, outside the plugin:

```bash
claude mcp add --transport http lexicite-key https://mcp.lexicite.com/mcp \
  --header "Authorization: Bearer ${LEXICITE_API_KEY}"
```

Claude Code expands `${VAR}` in `headers` of `.mcp.json` too, so a project `.mcp.json` can carry `"Authorization": "Bearer ${LEXICITE_API_KEY}"`. The plugin does not ship that header: if a configured `Authorization` header is rejected, Claude Code reports a failed connection and does not fall back to OAuth. Disable the plugin's own server in `/mcp` if you use both.

## Checks

`plugin/tests/check.sh` runs in CI: manifests parse, `.mcp.json` points only at the production MCP URL and carries no credentials, and every tool a skill or command names exists in the MCP tool registry (`crates/gateway/src/mcp/tools.json`).
