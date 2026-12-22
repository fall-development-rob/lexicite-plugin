---
name: regulatory-lookup
description: Look up regulation and legislation across the EU, UK, US federal and offshore financial centres with the Lexicite tools: articles, obligations, deadlines, penalties, Federal Register rules, bills, filings. Use for compliance and regulatory research questions.
---

# Regulatory lookup

Use only the `lexicite` MCP server. Answer from returned text. Never supply an article, obligation, fine or deadline from memory, and never present a paraphrase as the text of the law.

## Tools

- `lexicite_list_legislations`: what is available. Start here when you do not have a `legislationId`.
- `lexicite_search_knowledge`: search articles, obligations, FAQs or risk categories within one legislation.
- `lexicite_get_article`: one article by number. `lexicite_get_article_history` returns its revisions; `lexicite_get_article_extracts` returns facts extracted from its verbatim text (amounts, percentages, dates, cross-references).
- `lexicite_get_obligations`: obligations by legislation, role and risk level. `lexicite_get_derivation_chain` shows the source articles an obligation derives from; read them before relying on the obligation.
- `lexicite_check_deadlines`: deadlines and the next milestone.
- `lexicite_calculate_penalty`: potential penalty for a violation type given turnover. State the inputs you used.
- `lexicite_answer_question`: FAQ-based answer; treat as a pointer to articles, then confirm in the article text.
- `lexicite_search_legislative_documents`: Federal Register rules and notices, Congress.gov and Open States bills.
- `lexicite_search_case_law`: US court opinions.
- `lexicite_search_regulatory_data`: SEC EDGAR and openFDA reference records. This is not primary law. Never describe it as statute, regulation or case law.

## Workflow

1. Identify the jurisdiction and instrument. Use `lexicite_list_legislations` if unsure.
2. Retrieve the article text with `lexicite_get_article` before summarising an obligation, penalty or deadline. Obligation summaries are derived; the article is the authority.
3. For penalties, show the article that sets the amount and the inputs to `lexicite_calculate_penalty`.
4. Cite each point with the citation and source URL the tool returned. Note a record's licence and attribution if returned.

## Limits

- Say when a jurisdiction, instrument or period is not in the results. Not found means not covered, not that no law exists.
- Quote only what was returned. Mark your own commentary as such.
- Close with the returned disclaimer: general information, not legal advice.
