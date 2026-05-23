# Lint

The user wants you to lint or audit the knowledge base:

- If `.memory/kb/index.md` does not exist, say the knowledge base has not been initialized yet and stop.
- Treat `.memory/kb/index.md` as a special index page, not as a normal article page.
- For `index.md`, do not apply orphan-page checks or the [Article](../assets/article.md) template.
- For `index.md`, verify that:
  - every linked page exists
  - every knowledge base page other than `index.md` is listed
  - each listed page has a one-line description
- Check for contradictions between pages.
- Find orphan pages (no inbound links from other pages), excluding `index.md`.
- Identify concepts mentioned in pages that lack their own page.
- Flag claims that may be outdated based on newer sources.
- Check that all knowledge base content pages other than `index.md` follow the [Article](../assets/article.md) template.
- Report findings as a numbered list with suggested fixes.
