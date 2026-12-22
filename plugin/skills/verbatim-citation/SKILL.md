---
name: verbatim-citation
description: Check a legal citation or quotation against the Lexicite corpus, and quote law word for word with its source URL. Use when the user supplies a citation or quote, asks "does this say…", or when you are about to quote any statute, regulation or opinion.
---

# Verbatim quoting and citation checking

Rule: only quote what a Lexicite tool returned in this conversation. Give the source URL and licence the tool returned with each quote. If a tool did not return it, you do not have it. Say so; never reconstruct it or quote it from memory.

## Tools

- `badfaith_verify_quote`: checks that a quotation appears word for word (ignoring case, spacing, curly quotes, dashes; an ellipsis may stand for omitted words) in a stored state statute or cited opinion. Returns each document containing it, with context and source URL.
- `badfaith_get_statute`: verbatim statute section, official source URL, last-checked date.
- `lexicite_get_article`: verbatim article of a legislation.
- `lexicite_search_case_law`: opinions; a citation such as `410 U.S. 113` resolves by exact match first.
- `lexicite_search_legislative_documents`: rules, notices and bills; citation-shaped queries match exactly first.

## Checking a citation

1. Search by the citation string with the matching tool above.
2. Found: report the case or section name, the exact citation as stored, the source URL and licence.
3. Not found: report "not found in Lexicite". That is a coverage result, not proof the citation is wrong. Do not guess a correction.

## Checking or giving a quote

1. Run `badfaith_verify_quote` on the exact words.
2. Match: quote them in quotation marks with the citation and source URL from the result.
3. No match: do not present the words as a quotation. Retrieve the passage with the matching get tool and quote that, or say you cannot confirm it.
4. For text outside the bad-faith corpus, quote only passages you just retrieved with `lexicite_get_article` or the search tools, unaltered. Do not stitch passages together without marking omissions.

Anything that is your own wording goes outside quotation marks and is labelled as a summary.
