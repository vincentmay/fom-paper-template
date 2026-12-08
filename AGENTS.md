# Agent instructions

This repository is a Typst template for FOM papers; see README.md for layout and commands, docs/requirements.md for every FOM rule it implements and docs/decisions.md for the technical decisions.

## Language

- Code, identifiers, configuration keys, file names, code comments, commit messages and developer documentation are written in English.
- Manuscript content and generated document labels are German by default (`lang: "de"`). Do not translate citation keys, bibliographic metadata or prescribed official wording.
- docs/research-report.de.md is a German historical research report and stays German. docs/user-guide.de.md is the German guide for authors.

## Code quality

- Keep manuscript content (`main.typ`, `chapters/`, `appendix/`, data files) separate from reusable formatting (`template/`). Settings live in one place: the `paper(...)` call in `main.typ`.
- Prefer built-in Typst features and established, version-pinned packages over custom code. Keep interfaces small; do not add abstractions or code only to demonstrate architecture.
- Rules that differ between the guidelines are fields of the profiles in `template/guidelines.typ`; layout and checks read those fields instead of comparing guideline names. The manuscript imports only `template/lib.typ` (structure: docs/decisions.md, section Template structure).
- Format with typstyle 0.15.2 and run `scripts/build.ps1` or `scripts/build.sh` before committing; both must pass without errors or warnings. Look at the rendered pages when changing layout, not only at the build result.
- Pin tool versions with checksums (scripts/typst.lock, CI workflow); record version changes in docs/decisions.md.

## Choosing the settings for a paper

All settings are in the `paper.with(...)` call in `main.typ`; its comments list the allowed values. Take them from the module's task description, the module description and the examiner, in this order of precedence (IT guideline 7.1), and ask the author when a value is not stated:

1. `guideline`: `"it"` for the Hochschulbereiche IT-Management and Ingenieurwesen (Informatik, Wirtschaftsinformatik, engineering), `"general"` for the programmes in Anhang 13 of the general guideline (Wirtschaft & Management, Gesundheit & Soziales, Recht). A guideline named in the task description or chosen by the lecturer or first examiner wins. Wirtschaftspsychologie (APA) is not supported; say so.
2. `paper-type` from the exam form in the study plan or task: Projektarbeit → `"projektarbeit"`, Kleine/Große Seminararbeit → `"kleine-seminararbeit"`/`"grosse-seminararbeit"`, Hausarbeit → `"hausarbeit"`, Exposé → `"expose"`, Bachelor-/Master-Thesis → `"bachelor-thesis"`/`"master-thesis"`. Other names (Assignment, Fallstudie, Projektbericht) take the closest type and `document-type: [Name]`.
3. `citation-style`: only the values allowed for the guideline (`"footnote"`, `"harvard"`, IT also `"ieee"`). Use `"footnote"` unless the task or the supervisor names another style; a prescribed CSL file goes in as a root-relative path.
4. `word-limit: (min, max)` from the stated scope: „ca. 3.000 Wörter“ without tolerance → ±10 % `(2700, 3300)`; „+/- 10 %“ as stated; „pro Bearbeiter“ times the number of authors. Bachelor theses registered after 01.03.2026 default to `(6000, 12000)` (RPO § 30); for the exception programmes of the FAQ or a page-based scope, set the stated limit or `none` and compare the page count in the build note.
5. Title page fields required by the guideline: `supervisor`, `date`, `study-program`, student IDs; IT papers also `place`; theses and the general guideline also `degree`; the general seminar page also `semester` (as a string, `"4. Semester"`). Module-specific rows (e.g. Projektkürzel) go into `details`.
6. Parts: `bibliography`, `ai-tools` (when AI was used), `source-list` (interviews, norms, company documents, general guideline 2.7), `appendix`, `confidentiality-notice: fom-confidentiality-notice()` only when the author has agreed it with supervisor and company. Leave `declaration: auto` unless the examination office prescribes a form.

Then build, and resolve every warning of the document checks; a warning names the rule it comes from. Content requirements of the module (theory-practice transfer share, minimum number of sources, required chapters) are not checked; list them for the author.

## Content rules

- Which content belongs in Git depends on the repository:
  - The template repository itself (`vincentmay/fom-paper-template`) contains only reusable code and clearly synthetic example content: no real papers and no personal data.
  - In a private repository created from the template for a paper, the author's own manuscript, data, code, figures and results belong in Git, including the name and student ID required on the title page.
- Never commit credentials or other secrets (passwords, tokens, keys, access data), in any repository.
- In every repository, keep these out of Git by default and use `private/` (git-ignored) instead: signatures, personal data beyond the title page, licensed full texts and course material, and official FOM originals (guidelines, declaration forms, logos). An exception needs the author's deliberate decision for their own private repository and the necessary rights; the author's decision alone grants no rights to third-party originals.
- Do not invent sources, page numbers, quotations or AI model versions. Example content must be clearly synthetic or verifiable from openly accessible originals.
- Cite with page locators in the form of the chosen style (docs/user-guide.de.md, section 4): footnote styles `#footnote[Vgl. @key[S.~12].]` for paraphrases and `#footnote[@key[S.~12].]` for direct quotes; Harvard `(vgl. @key[S.~12])` in the text; IEEE `@key[S.~12]`. With the general guideline every source needs a `shorttitle` (Stichwort). Record AI use in `ai-tools.bib`; with the IT guideline cite the tool in the running text (`@key` gives „(Herausgeber, Jahr)“) and list the prompts in the appendix, with the general guideline cite it like a source with `[Zugriff am TT.MM.JJJJ]`.
- When the build warns that two cited works share first author and year, check the letters (2024a, 2024b) against the bibliography; never change dates or other metadata to silence it.
- The declaration (`fom-declaration`, attached by default with the IT guideline only) reproduces the wording of IT guideline 7.2 verbatim, identical to the general guideline's Anhang 8 and the wording confirmed at registration. Do not change that wording, sign it or fill in place and date for the author; only a wording or form handed out by the examination office may replace it.
- Module and examiner requirements override the guidelines; do not claim full FOM conformity. When a new FOM document or version appears, update docs/requirements.md together with the code.
- Do not submit work or send messages to third parties.

## Literature, Lemma and group work

Lemma, a study app, creates papers from this template, places its own instructions above this file and writes Agent Skills (`.claude/skills/lemma-*`, `.agents/skills/lemma-*`). The rules below also apply without Lemma wherever they make sense; the content rules above stay in force.

- If a `lemma` MCP server is configured (`.mcp.json`) or Lemma's skills exist, follow them. Add and change literature only through Lemma's tools, never by editing `references.bib` by hand; record one row per citation in the evidence ledger and run `check_evidence` before a chapter is done.
- Cite page numbers and quotations only from full texts actually read, not from abstracts, metadata or search excerpts.
- Licensed database content (EBSCO through the FOM library) must not be processed by AI tools; campus or VPN access is no permission (docs/research-report.de.md, section Literaturrecherche ist eine eigene Integration). Full texts in `literature/` stay on the computer and are never committed.
- In a group repository shared on GitHub: pull before working, use one branch and pull request per chapter (`kapitel/<name>`) and leave other members' chapters alone (shares are marked with `#authored-by`, docs/user-guide.de.md, section 8). `GRUPPE.md` and `lemma.json` are local and never committed. With Lemma, attach the pull request to the chapter's task with `project_task`; the task then follows the pull request (review while open, done once merged).
