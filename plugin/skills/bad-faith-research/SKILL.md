---
name: bad-faith-research
description: Research US insurance bad-faith law across states (statutes, damages, limitation periods, case citations) using the Lexicite tools. Use when the user asks how a state treats bad faith, unfair claims practices, punitive damages or limitation periods, or wants a multi-state comparison.
---

# US insurance bad-faith research

Use only the `lexicite` MCP server. Every statement of law in your answer must come from text a tool returned in this conversation. Never state a statute, section number, holding, period or citation from memory, and never fill a gap with what a state "probably" provides. If the tools return nothing, say so.

## Tools

- `badfaith_search_statutes`: search verbatim state statute text (unfair claims practices acts, bad-faith and fee statutes, punitive damages, limitation periods). Supports quoted phrases, OR and -exclusions.
- `badfaith_get_statute`: the verbatim text of one section, with official source URL and last-checked date. Without a number it lists the state's stored sections.
- `badfaith_get_jurisdiction`: the bad-faith profile of one state, DC or territory (regulation, bad faith, damages, limitation period) from the 2025 survey.
- `badfaith_check_element`: one element of one state's law.
- `badfaith_statute_of_limitations`: the limitation period when derivable, with its citation.
- `badfaith_compare`: an aligned matrix of the best-matching passage per state for a topic.
- `badfaith_search`: hybrid search over the 55-jurisdiction survey.
- `badfaith_find_cases`: case and statute citations for a topic, optionally for one jurisdiction.
- `lexicite_search_case_law`: search court opinions; citation-shaped queries match exactly first.
- `lexicite_search_case_index`: search all published US case law by name, citation or holding; ranked by how often each case is cited.
- `lexicite_get_case_treatment`: treatment signals for one case (later opinions that overruled, abrogated, superseded, criticized or questioned it), each with the citing case and its own sentence.
- `badfaith_verify_quote`: confirm a quotation appears word for word.

## Workflow

1. Name the state(s) and the issue. Ask if either is missing.
2. For a single state: start with `badfaith_get_jurisdiction`, then `badfaith_search_statutes` and `badfaith_get_statute` for the operative text.
3. For several states: `badfaith_compare`, then `badfaith_get_statute` for each section you rely on.
4. For cases: `badfaith_find_cases`, then `lexicite_search_case_law` to read the opinion text. A citation that only appears in a survey passage is a pointer, not a checked opinion; say so.
   Before relying on a case, run `lexicite_get_case_treatment` and report any negative signal with the treating case and its sentence. These are signals, not a citator: no signal does not mean the case is still good law, so never say it is; tell the user to confirm with a citator.
5. Before quoting anything, run `badfaith_verify_quote` on the exact words you intend to quote.

## Answer format

- Quote verbatim, in quotation marks, and give the citation and `sourceUrl` the tool returned for each quote. Keep the tool's provenance and last-checked date.
- Separate what the sources say from your own reading, and label the reading as yours.
- Say which states you did not find or could not cover. Coverage is not all 50 states yet; a missing state is a gap, not a "no law".
- End with the disclaimer the tools return: general legal information, not legal advice.
- If a tool answers `tool_not_in_plan` or reports a quota limit, report that. Do not work around it from memory. See the `licence-and-tiers` skill.
