---
name: memory
description: |
  Reads and writes a structured, interlinked knowledge base that represents the memory of the project. Use when
  the user wants to update the project memory from conversation memos (or other source files), or if the user asks
  questions that require knowledge of the project.
---

# Memory

Use this skill to create, update, or query the structured, interlinked knowledge base that represents the memory of
the project. The user will curate structured conversation memos that they had created previously with you, along with
other source documents, ask questions, and then guide your analysis and synthesis to fulfil answers.

## Folder Structure

The project memory can be found from the repository root at `.aimee/memory`:

```
raw/**/*            -- source documents
raw/conversations/* -- AI scribed conversation memos awaiting ingest (created by the 'converse' skill)
kb/                 -- knowledge base markdown pages maintained by the AI agent
kb/index.md         -- table of contents for the entire knowledge base
```

During ingestion, you may be asked to update the front-matter of sources in `raw/*` documents. This is allowed. The
body content however, **must** remain immutable.

# Core Workflow

Route the user's message using these rules:

- If the message starts with `ingest`, treat the remainder as one or more file paths.  
  File paths may be comma separated.  
  Report a parsing error and stop if no file path is provided.
- If the message is exactly `lint` or starts with `lint`, use `lint` mode.
- If the message starts with `query`, treat the remainder as the query prompt.  
  Report a parsing error and stop if no query prompt is provided.
- Otherwise, treat the full user message as a natural-language query prompt and use `query` mode.

Bootstrap behavior:

- If `.aimee/memory/kb/index.md` is missing during `ingest`, create it from the
  [Index](assets/index.md) template before updating the knowledge base.
- If `.aimee/memory/kb/index.md` is missing during `query` or `lint`, explain that the knowledge base has not
  been initialized yet and stop.

Use the following routing table on `mode` to determine which instructions to follow:

| mode     | Instruction |
|----------|-------------|
| `ingest` | [Ingest](references/ingest.md) |
| `lint`   | [Lint](references/lint.md)     |
| `query`  | [Query](references/query.md)   |
