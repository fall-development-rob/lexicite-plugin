# Lexicite plugin for Claude Code

Verbatim, source-linked legal research in Claude Code: US insurance bad-faith
law by state, EU / UK / US federal / offshore financial regulation, and
citation checks, served by the hosted Lexicite MCP server
(`https://mcp.lexicite.com/mcp`). Nothing runs locally and the plugin ships no
credentials.

## Install

```
/plugin marketplace add fall-development-rob/lexicite-plugin
/plugin install lexicite@lexicite
```

Then run `/mcp`, choose **lexicite** and sign in with your Lexicite account
(OAuth). What you can use depends on your plan at https://lexicite.com.

Using an API key instead (e.g. for headless `claude -p`): see
[plugin/README.md](plugin/README.md).

## What's inside

| Path | What |
|---|---|
| `plugin/.mcp.json` | The hosted Lexicite MCP server (HTTP, OAuth) |
| `plugin/skills/` | bad-faith-research, regulatory-lookup, verbatim-citation, licence-and-tiers |
| `plugin/commands/cite.md` | `/lexicite:cite <citation>` |
| `registry/tools.json` | Snapshot of the server's tool list, used by the checks |
| `plugin/tests/check.sh` | CI: production URL only, no credentials, every tool a skill names exists |

The skills tell Claude to quote only text the Lexicite tools return, with its
source and licence, and never to state law from memory.

Support: support@lexicite.com
