# Ingest

The user wants to ingest one or more source files into the current knowledge base. You should:

- Read each file given in the file paths provided by the `file` argument.
- If a conversation memo from `.aimee/memory/raw/conversations/*` has front-matter indicating that it has already
  been ingested (i.e., `status` is `ingested`), then warn the user that the conversation has already been
  processed, and ignore it.
- Discuss key takeaways with the user before writing anything.
- If `.aimee/memory/kb/index.md` does not exist, create it from the [Index](../assets/index.md) template.
- Create or update concept pages for each major idea or entity.
- Use standard Markdown links to connect related pages.
- Update `.aimee/memory/kb/index.md` with new pages and one-line descriptions.

A single source may result in you touching 10-15+ knowledge base files. That is normal.

## Page Format

Use and follow the [Article](../assets/article.md) template when creating a page.

## Citation Rules

- Maintain a page-level `### Sources` section listing every source used to build or update the page.
- Add inline citations for concrete facts, decisions, dates, and any claim that is disputed, surprising, or
  likely to be audited later.
- Use the format (source: source) after the claim.
- If two sources disagree, note the contradiction explicitly.
- If a claim has no source, mark it as needing verification.

When referencing sources, for file being ingested from `.aimee/memory/raw/*`, use the source filepath relative to
`raw`. Otherwise use the source filepath relative to the repository root.

If you have ingested a conversation memo then update its front-matter, changing `status` to `ingested` to indicate
that the memo has now been included in the knowledge base.
