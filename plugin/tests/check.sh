#!/usr/bin/env bash
# Keeps the Claude Code plugin honest (INV-57..INV-60, ADR-0031).
# Run from anywhere: plugin/tests/check.sh
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
plugin="$root/plugin"
tools_json="${LEXICITE_TOOLS_JSON:-$root/registry/tools.json}"
prod_url="https://mcp.lexicite.com/mcp"
fail=0
err() { echo "FAIL: $*" >&2; fail=1; }

# Manifests parse and agree.
jq -e . "$root/.claude-plugin/marketplace.json" "$plugin/.claude-plugin/plugin.json" "$plugin/.mcp.json" >/dev/null \
  || err "a manifest is not valid JSON"
[ "$(jq -r .name "$plugin/.claude-plugin/plugin.json")" = "lexicite" ] || err "plugin name must be lexicite"
[ "$(jq -r '.plugins[0].source' "$root/.claude-plugin/marketplace.json")" = "./plugin" ] || err "marketplace must point at ./plugin"
[ "$(jq -r '.plugins[0].name' "$root/.claude-plugin/marketplace.json")" = "lexicite" ] || err "marketplace entry name must be lexicite"

# INV-57: .mcp.json points only at the production MCP origin, over HTTP transport.
urls="$(jq -r '.mcpServers[] | .url // empty' "$plugin/.mcp.json")"
[ "$urls" = "$prod_url" ] || err ".mcp.json urls must be exactly $prod_url, got: $urls"
[ "$(jq '[.mcpServers[] | select(.type != "http")] | length' "$plugin/.mcp.json")" = "0" ] || err "every server must use type http (no local stdio server)"
[ "$(jq '.mcpServers | length' "$plugin/.mcp.json")" = "1" ] || err "exactly one server expected"

# INV-59: no credentials. No headers in .mcp.json, no key-shaped strings anywhere in the plugin.
[ "$(jq '[.mcpServers[] | select(has("headers") or has("env") or has("headersHelper"))] | length' "$plugin/.mcp.json")" = "0" ] \
  || err ".mcp.json must not define headers, env or headersHelper"
if grep -rEn 'lx_[A-Za-z0-9]{8,}|lxo_(at|rt)_|Bearer [A-Za-z0-9_-]{16,}|sk_(live|test)_' "$plugin" "$root/.claude-plugin" >/dev/null; then
  err "credential-shaped string found in plugin files"
fi

# INV-58: every tool a skill or command names exists in the registry.
mapfile -t registry < <(jq -r '(if type=="array" then . else .tools end)[].name' "$tools_json")
[ "${#registry[@]}" -gt 0 ] || err "empty tool registry"
mapfile -t named < <(grep -rhoE '\b(lexicite|badfaith)_[a-z_]+\b' "$plugin/skills" "$plugin/commands" | sort -u)
[ "${#named[@]}" -gt 0 ] || err "no tool names found in skills"
for t in "${named[@]}"; do
  printf '%s\n' "${registry[@]}" | grep -qx "$t" || err "skill/command names unknown tool: $t"
done

# Every skill has frontmatter name matching its directory, and a description.
for d in "$plugin"/skills/*/; do
  n="$(basename "$d")"
  grep -q "^name: $n\$" "$d/SKILL.md" || err "skills/$n/SKILL.md: name must be $n"
  grep -q '^description: ' "$d/SKILL.md" || err "skills/$n/SKILL.md: missing description"
done

# INV-60: every skill and command carries the no-fabrication instruction
# (a coarse sentinel: it must speak of returned text and of not using memory).
for f in "$plugin"/skills/*/SKILL.md "$plugin"/commands/*.md; do
  grep -qi 'returned' "$f" && grep -qi 'memory' "$f" || err "$f: missing the 'only returned text, never from memory' instruction"
done

[ "$fail" = 0 ] && echo "plugin checks passed (${#named[@]} tool names, ${#registry[@]} in registry)"
exit "$fail"
