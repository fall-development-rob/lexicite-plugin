---
description: Check a citation or quotation against Lexicite and report its verbatim text, source URL and licence.
---

Check this against Lexicite: $ARGUMENTS

Follow the `verbatim-citation` skill. Use only the `lexicite` MCP tools.

1. Decide whether the input is a citation (statute section, case reporter cite, article number) or a quotation.
2. For a citation, look it up with the matching tool. For a quotation, run `badfaith_verify_quote`.
3. Report: found or not found; the exact citation as stored; the verbatim text returned (in quotation marks); the source URL; the licence and `commercialUse` flag.
4. If not found, say "not found in Lexicite" and that this means not covered, not wrong. Do not guess a correction or quote from memory.
