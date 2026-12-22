---
name: licence-and-tiers
description: Explain Lexicite plan limits and the commercial-use licence caveat. Use when a Lexicite tool returns tool_not_in_plan, a quota or rate error, a record flagged commercialUse=false, or when the user asks whether they may reuse returned text in a commercial product.
---

# Licences, tiers and commercial use

Every record carries a licence and a `commercialUse` flag with its provenance. Report them; do not infer them.

## Commercial use

- `commercialUse=false` content (for example some offshore-jurisdiction sources) is free-tier only. Paid tiers never receive it, and some MCP search tools leave it out for every tier, so its absence from results is expected, not an error. If a result does carry that flag, tell the user it may not be reused commercially, and name the licence and attribution the tool returned.
- `commercialUse=true` content is public-domain or openly licensed (for example US statutes and court opinions). Still give the source URL and attribution when the tool returns one.
- If the user wants to reuse text commercially and the flag or licence is missing from the result, say you cannot confirm it. Do not assume it is free to reuse.
- Do not suggest ways around a licence fence, and do not copy fenced text from elsewhere to fill a gap.

## Plans and limits

- The tools you can call depend on the account's plan. A call outside the plan fails with `tool_not_in_plan` and an upgrade URL; a call over quota fails with a quota or rate-limit error. Relay the message and the URL. Do not retry in a loop, and do not answer the question from memory instead.
- Sign-in through OAuth (via `/mcp`) and an API key give the same plan and the same limits.

## What this plugin does not do

It gives no legal advice and no generated law. If a tool returned nothing, the answer is that nothing was found.
