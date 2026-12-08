# Technical decisions

Date: 2026-10-23, citation style and FOM conventions revised 2026-10-24, guidelines and paper types added the same day, template structure recorded the same day. Context: [research-report.de.md](research-report.de.md) (German research report); requirements: [requirements.md](requirements.md).

## Typesetting system: native Typst

The template uses **native Typst 0.15.1** as its only typesetting system. Bibliographies use BibLaTeX `.bib` files with Typst's built-in CSL engine; the template implements the IT guideline and the general FOM guideline, each with the citation styles it allows (see [Guidelines and citation styles](#guidelines-and-citation-styles)). Live preview runs in VS Code with the Tinymist extension; PDFs are built with pinned scripts for Windows (PowerShell) and Linux/macOS (bash).

Quarto and LaTeX are not offered as parallel backends. LaTeX remains the documented fallback if a module prescribes something Typst cannot do (see [limitations](#known-typst-limitations)).

### How the candidates were compared

The research report narrowed the field to native Typst, Quarto with Typst, and LuaLaTeX with Biber. Office, Markdown/Pandoc, HTML/CSS and other systems were assessed there from primary documentation and not installed again here.

The same small representative document was written for all three finalists: page and section locators, two works by one author in the same year, four authors (et al.), an online source with a long URL, an AI tool entry, a footnote, figure, table, equation, cross-references and lists of figures and tables. All runs happened on the same Windows 11 machine on 2026-10-23. Times are wall-clock times of single runs unless stated otherwise; they show orders of magnitude, not benchmarks.

| | Native Typst 0.15.1 | Quarto 1.10.19 (Typst backend) | LuaLaTeX + Biber (MiKTeX, already installed) |
|---|---|---|---|
| Installation | One binary: 22 MB download, 52 MB `typst.exe`, no admin rights | 148 MB download, 505 MB unpacked; bundles Pandoc and Typst 0.15.1 | 493 MB MiKTeX on this machine, yet `biblatex-apa` was missing; `latexmk` needs Perl (not installed) |
| Spike build | 0.4 s | 7.6 s first, 2.5 s second render | 15.3 s for the required 4 passes, 4.1 s for one pass |
| Full example paper (18 pages) | median 0.69 s over 5 runs (first cold run up to 6 s while packages and fonts load) | not built | not built |
| German APA with locators | `(Mustermann, 2024a, S. 12)`, prose form `Mustermann (2024b, S. 50)`; year suffixes later found to be assigned incorrectly (see below) | same output (uses Typst's engine) | `biblatex-apa` not installed; `authoryear` used instead |
| Citation prefix "vgl." | not supported by Typst `cite` | **silently dropped** from `[vgl. @key, S. 3]` | supported (`\parencite[vgl.][3]{key}`) |
| Second bibliography (KI-Verzeichnis) | built in since 0.15 (`bibliography` per file) | requires raw Typst code | needs `biblatex` categories/sections |
| Lists of figures/tables | yes (`outline`) | `lof`/`lot` produced no lists in this spike | yes |
| Missing citation key or label | compile error with file and line | via Typst | only a warning; PDF is produced with placeholder marks |

Typst also exports tagged PDF and PDF/A-2b directly; the example paper passes veraPDF 1.30.3 validation for PDF/A-2b ([verification report](verification-report.md)).

### Reasons

1. **Simple, reproducible setup on Windows.** One pinned, checksum-verified binary; no TeX distribution, Perl or package manager. Linux and macOS use the same release.
2. **Fast feedback.** Sub-second builds and incremental live preview make it practical to check layout while writing, for people and agents alike.
3. **Plain-text sources that agents handle well.** Markup, configuration and data are ordinary text files with clear error messages pointing to file and line.
4. **Required features built in:** CSL bibliographies with locators, multiple bibliographies, cross-references, outlines, equations, code highlighting, PDF/A and tagging. Established packages from Typst Universe cover abbreviations (glossarium), charts (lilaq) and Gantt charts (timeliney), all MIT-licensed and pinned by version.
5. **Quarto adds a layer without benefit for a PDF-first template**: it uses the same Typst engine, loses citation prefixes silently and needs raw Typst for the FOM-specific parts anyway.
6. **LaTeX is mature but heavier** in installation, build orchestration and diagnostics; the previous LaTeX setups showed exactly these maintenance problems.

## Template structure

The manuscript (`main.typ`, `chapters/`, `appendix/`, bibliography and data files) is kept apart from the reusable layout in `template/`, which a paper repository leaves unchanged. `main.typ` and the chapters import only `template/lib.typ`; all settings are arguments of `paper` there.

| File in `template/` | Responsibility |
|---|---|
| `lib.typ` | `paper`: validates the settings, sets page layout and typography, assembles front matter, text and back matter in the guideline's order; re-exports the components |
| `components.typ` | elements for the manuscript and `main.typ`: `caption-source`, `authored-by`, `bibliography-here`, `full-page`, `signature-lines`, `fom-declaration`, `fom-confidentiality-notice` |
| `guidelines.typ` | the two guideline profiles and the paper types, as data |
| `title-page.typ` | the title page variants of the guidelines' samples |
| `bibliography.typ` | BibLaTeX parsing for the checks, the bibliography with gaps between initial letters and the "Internetquellen" section, and the document's bibliography as recorded by `paper` (rendered in the back matter or by `bibliography-here`) |
| `checks.typ` | document checks, run by the build scripts after compiling |
| `i18n.typ` | generated labels per document language |
| `util.typ` | the settings state and content helpers shared by the modules |
| `styles/` | the CSL styles of both guidelines and the derived IEEE style |

`paper` records the resolved settings twice: in a state that components read during layout (`caption-source` depends on guideline and citation style), and in the metadata element `<template-settings>` that the checks query. The checks run outside the document with `typst eval` because querying references inside the document does not converge; the markers `<template-main-start>` and `<template-main-end>` delimit the text part for them, `<template-footnote-entry>` marks where the footnote area of a page begins and `<template-long-table>` a table longer than a page. Rules that differ between the guidelines are fields of the profiles in `guidelines.typ`, so layout and checks read the same data instead of comparing guideline names.

The test documents in `tests/` are named after guideline and citation style (`it-footnote`, `general-harvard`) or guideline and paper type (`it-bachelor-thesis`, `general-master-thesis`).

## Guidelines and citation styles

### One setting for the guideline

The FOM has one guideline per group of Hochschulbereiche ([requirements.md](requirements.md#documents)). They differ in the order of parts, caption positions, source lines, Sperrvermerk, bibliography layout, AI citation and declaration, and they allow different citation styles; the lecturer or first examiner decides which one applies. The template therefore has one setting, `guideline: "it" | "general"`, and keeps the differences as data in `template/guidelines.typ` instead of separate templates or many independent switches: a paper cannot combine, say, the general guideline's captions with the IT guideline's Sperrvermerk, which neither guideline allows. `citation-style` accepts only the styles of the selected guideline; other values stop the build. A CSL path remains possible for a style a module prescribes (IT guideline 7.1). Wirtschaftspsychologie (APA 7, DGPs) differs in nearly every layout rule and is not offered.

`paper-type` selects the title page variant (theses after IT Anhang I and general Anhang 4, other papers after IT 5.1 or general Anhang 3), the label and, for Bachelor theses, the scope of RPO § 30. Scope otherwise comes from the module description and is set with `word-limit`; hard-coding the module values found (3.000, 4.000, 2.000 words) would be wrong for other modules.

Bibliography, Quellenverzeichnis, KI-Verzeichnis and appendix are parameters of `paper` instead of content after the body. Only then can the template put them in the guideline's order (IT: bibliography, KI-Verzeichnis, appendix; general: appendix, bibliography, KI-Hilfsmittelverzeichnis) and keep the appendix numbering away from the bibliography headings.

### IT guideline: footnotes, short reference, IEEE

A review against the IT guideline and two FOM papers submitted in 2026 (a project report and a seminar paper, not in this repository) found that both papers cite in footnotes, `Vgl. Mustermann, E., 2024, S. 47.`, with an alphabetical author-year bibliography. The IT guideline lists footnotes, short reference (Harvard/APA) and IEEE (2.7) and leaves the exact form open („gestaltbar“, 6.2.3). Footnotes are the default:

- **Writing:** an ordinary Typst footnote around ordinary citations: `#footnote[Vgl. @key[S.~12].]`, `#footnote[@key[S.~58].]`, several sources separated by `;`. This allows any wording („Vgl.“, „S. dazu“, „zitiert nach“, „in Anlehnung an“). A CSL note style was rejected: CSL cannot add „Vgl.“ to some citations and not to others.
- **`it-footnote.csl`:** citation `Nachname, V., Jahr, Fundstelle`, more than three authors as `Erstautor, V. et al.` (6.2.3), `o. J.` and `o. V.`; bibliography sorted by first author, year and title, `Nachname, Vorname, … (Jahr): Titel, in: Zeitschrift, Jg. (Jahr), Nr. x, S. a–b`, online sources with `<URL> [Zugriff am TT.MM.JJJJ]`, DOI as link, no final period. Anhang II gives „allgemeine Formate“ whose own examples are not consistent; the template keeps one consistent form close to them, as in both submitted papers.
- **`it-harvard.csl`:** `Nachname, Jahr, Fundstelle`, „Beispiel und Muster“, more than three authors `et al.`, same bibliography. Typst cannot put „vgl.“ inside the parentheses of a citation, so the author writes `(vgl. @key[S.~24])` and the style prints no brackets.
- **IEEE:** `template/styles/ieee-de.csl`, the official `ieee.csl` (CSL styles repository commit `b6f9ca4`, CC BY-SA 3.0) with one change, no comma before „und“. Page numbers go into the locator (6.2: required with every style). Typst numbers sources by first citation, so year suffixes do not occur.
- **AI tools (`it-ai.csl`):** 6.2.4 prescribes publisher and year „im Fließtext … in Klammer“, `(OpenAI, 2023)`, and an entry like its example in the KI-Verzeichnis. An earlier revision of the template had put AI citations into footnotes without parentheses, as one submitted paper did; the literal rule wins, so the style prints the parentheses and the checks warn about AI citations in footnotes, with every IT style.

### General guideline: Chicago-Style with Stichwort, Harvard-Style

- **`general-footnote.csl`** (3.2): `Nachname, V., Stichwort, Jahr, Fundstelle`, the author in italics as in the guideline's samples, three or more authors `et al.`. The Stichwort is BibLaTeX `shorttitle` (CSL `title-short`); the checks report cited sources without it, because CSL would silently print the full title. Bibliography after 2.6 and Anhang 12: `*Nachname, Vorname* (Stichwort, Jahr): Titel, n. Aufl., Ort: Verlag, Jahr`, contributions `in: *Herausgeber* (Hrsg.), Sammelwerk, Jahr, S. a–b`, journals `in: Zeitschrift, Jg. (Jahr), Nr. x, S. a–b`, online `<URL> (JJJJ-MM-TT) [Zugriff JJJJ-MM-TT]`; no DOI or URL for printed works, because the guideline cites the printed version (3.2).
- **`general-harvard.csl`:** `(Theisen, 2021, S. 155)`, `(vgl. Mayer, 2019, S. 438)`, written as `(vgl. @key[S.~438])`; bibliography without Stichwort (2.6, footnotes 55 and 65).
- **AI applications (`general-ai.csl`):** 1.6 asks for system, version and date of the communication, `ChatGPT, Version 3.5, Zugriff am 01.11.2023.`; the date differs per use, so it is the citation's supplement. The KI-Hilfsmittelverzeichnis lists `ChatGPT, Version 3.5` (2.9).
- **Bibliography layout (`template/bibliography.typ`):** 2.6 asks for a blank line between initial letters and online sources in a section „Internetquellen“ at the end. CSL cannot group entries and Typst gives no access to single entries, so the template renders one bibliography per initial letter (and per letter of the online sources) from the entries of the `.bib` file. Typst resolves each citation in the bibliography that contains its key, and groups without cited entries print nothing. A bibliography inside a `context` block cannot be made conditional (citations stop resolving), so only the gaps and the „Internetquellen“ heading depend on what is cited. The hanging indent of 1 cm replaces Typst's 1.5em by rebuilding the entry blocks in a show rule.
- **Figures and formulas:** captions above, left-aligned and bold, the source as `Quelle: …` below (2.3); formulas in `figure(kind: "formula")`, indented by 1 cm (2.5).
- **Checks** for the rules a computer can test: footnotes start with a capital letter and end with a period, several sources in one footnote are in chronological order (3.2), a chapter has a short introduction before its first subsection (1.1, footnote 2), no figure starts a section (2.3), every figure has a source line.

### Year suffixes

Typst 0.15.1, the latest release, still assigns year suffixes in the order of first citation instead of the bibliography order: citing *Zeta* (2024) before *Alpha* (2024) by the same author yields *Zeta* 2024a and *Alpha* 2024b, while the bibliography lists *Alpha* first. This is a known bug in hayagriva, Typst's citation engine ([hayagriva#330](https://github.com/typst/hayagriva/issues/330), [#469](https://github.com/typst/hayagriva/issues/469); [#416](https://github.com/typst/hayagriva/issues/416) drops suffixes when `prose` and normal citations of such works are mixed). It affects every author-year style, including the template's own, and was reproduced again with `tests/it-footnote.typ` and `tests/general-footnote.typ`.

Workarounds such as invisible citations in bibliography order or altered years were rejected because they hide the problem or falsify metadata. Instead the build warns whenever two cited works in an author-year bibliography share first author and year, so the author checks the letters by hand. The check reads the cited keys from the document and first author and year from the `.bib` files with simple patterns that fit one-field-per-line exports (Zotero, Better BibTeX); numeric styles (CSL `citation-format="numeric"`, built-in IEEE) are skipped. The first version of the template chose IEEE as default only to avoid this bug; a documented check is the better trade-off than defaulting to a style that neither reviewed paper uses.

## Interpretations of the guidelines

Each guideline is applied as written where it is explicit, to the millimetre ([requirements.md, Measured layout](requirements.md#measured-layout)). Where it names alternatives, the template offers them as settings (`font`, `back-matter`). Where it gives no number, the template follows the closest FOM sample: the general guideline, which is itself set by its paper rules (measured), and the explicit samples of the IT guideline; the IT guideline's own pages use the FOM corporate design and are not a sample of a paper. Where neither rule nor sample exists, the rule of the other guideline applies if there is one. The look of two submitted LaTeX papers ([parity report](parity-report.md)) is available as optional settings where no FOM document requires it, off by default. In detail, including the items an earlier revision left open:

- **Declaration.** `fom-declaration()` reproduces the wording printed in IT guideline 7.2 verbatim, identical to general Anhang 8 and to the declaration confirmed at registration in the campus. Since 01.03.2024 it is confirmed at registration and needs no handwritten signature (campus „KI in Prüfungen“). IT 7.2 still recommends attaching it as the last page, so the IT profile does; the general guideline says it need not be attached (2.10), so that profile does not. The lines below it read „Ort, Datum“ and „Unterschrift“ as printed under the declaration in 7.2 and Anhang 8 (an earlier revision used the Sperrvermerk's labels). The scope line „(schriftliche und mündliche Prüfungsleistungen; ausgenommen Klausuren)“ is not printed. It stays German in English papers: the English guidelines and the 2017 English form are translations with differing wording, while the German text is the one confirmed in the campus.
- **„ebd.“** Both guidelines allow it („kann“); the template repeats the short citation, which both allow too.
- **Blank line between initial letters:** required by the general guideline (2.6), not mentioned by the IT guideline; used with both, as in both submitted IT papers, except with numeric styles (IEEE), whose list is in citation order.
- **„Internetquellen“:** a separate section in the general guideline, one list in the IT guideline (6.3); per profile.
- **Algorithmenverzeichnis:** from two algorithms with the IT guideline („wenn mehrere“, 5.9.1); the general guideline does not mention algorithms, so there the list appears from one like the other lists.
- **Scope:** RPO § 30 for Bachelor theses (6.000–12.000 words), module descriptions for everything else. The count follows general guideline 1.2 („Textteil ohne Abbildungen, Tabellen, Formeln, Anhang und Verzeichnisse“) with the established package wordometer; footnotes are reported separately because no document says whether they count.
- **„Eigene Darstellung“:** omitted with the IT guideline (6.2), required with the general guideline (2.3). The library's copyright handout asks for „eigene Darstellung nach [Autor]“ on modified figures but defers the format to the guidelines; „In Anlehnung an“ covers it.
- **Confidentiality notice.** IT: after the title page without page number and TOC entry, announced on the title page (7.2). General: after the lists with a roman page number and TOC entry (1.3), not announced. Wording of the samples: the general sample says „Abschlussarbeit“, the IT sample „Arbeit“.
- **Et al.:** from four authors (IT 6.2.3), from three (general 3.2).
- **Footnotes.** Ragged right with the number in its own column, as the general guideline recommends and as in both submitted papers.
- **Abbreviations** are sorted by the printed short form, case-insensitive (IT 2.5).
- **Title page.** IT papers other than theses show the fields of 5.1 with „Fertigstellung: Ort, Datum“; theses and the general guideline show „Abgabedatum“ as their samples do. The FOM provides the thesis title page after registration (general 2.1); `title-page` accepts it as a full page.
- **Particles.** „von Schubert“ sorts under S in the general profile (2.6) and prints as „Schubert, Sonja von“.
- **Page numbers** are centred on the text block with both guidelines: the general guideline recommends it, „1 cm rechts von der geometrischen Mitte“ (1.2 no. 10), the IT guideline names no position (5.2.1); two-sided documents put them outside (IT 5.2.1). The header line starts 2 cm below the top edge: both guidelines give Word's header distance („Einstellung des Abstands vom Seitenrand der Kopfzeile“), which measures to the top of the header line, as the general guideline itself shows (page number baseline 23.9 mm). No rule below it (`header-rule` optional).
- **Line spacing.** „1,5-zeilig“ is Word's „1,5 Zeilen“: 1.5 × the font's single line (1.15 em for Times New Roman and Arial), 20.7 pt at 12 pt, as measured in the general guideline itself (20.64–20.76 pt). Until 2026-11-18 the template used 18 pt to reach the IT guideline's „ungefähr 37 Zeilen“; that figure, like its „60 Zeichen“, cannot be reached together with 12 pt, the margins and 1.5 lines (the general guideline itself has 32.5 lines of 85 characters), so the explicit setting wins. The template reproduces Word's line model: a line box spans the whole line (baseline 0.934 em below its top), paragraphs add 6 pt after, headings and captions 12 pt before and 6 pt after, and of two adjacent spacings the larger counts, as in Word and in the guideline's own pages (text → heading 32.7 pt).
- **Fonts.** `font: "Arial"` takes the size and footnote size named by the guideline; any other font needs explicit sizes, because only these two are documented.
- **Long tables.** IT 5.6 allows a table over several pages if title and header row are repeated; 7.4 recommends splitting it. A table longer than a page gets an extra first header row whose content shows only where the table continues (Typst 0.15 evaluates `context` in each repetition of a header): „Tabelle n: Titel (Fortsetzung)“ above the repeated header row; the wording „(Fortsetzung)“ is the usual one, IT 5.6 only asks for the title. Shorter tables move to the next page as a whole, table rows are never split, and the checks note the recommendation to split.
- **Samples without a rule.** Taken from the general guideline's own pages for both guidelines: footnote separator (50.8 mm × 0.6 pt), footnote indent (5 mm), table of contents (indents, leaders, spacing), lists (marker at the margin, text at 1 cm), heading sizes with the general guideline (text size). From the IT samples: table rules (5.6), hanging indent of the bibliography (Anhang II, 7.5 mm), title page (Anhang I), signature lines of the declaration (7.2). IT captions keep the text size and regular weight, centred like the figures (5.7): the IT guideline's own grey, bold, small captions belong to its corporate design.
- **Bibliography in the text.** Module templates may place the bibliography inside a chapter (KI project template: „2.4 Literatur“); `bibliography-here()` renders it there and removes it from the back matter. The order of the back matter itself is free with the IT guideline (6.3, `back-matter`), fixed with the general one (1.1).

## Known Typst limitations

These are documented for authors in [user-guide.de.md](user-guide.de.md):

- In author-year styles: year suffixes (2024a/2024b) follow the order of first citation, not the bibliography order (see [Year suffixes](#year-suffixes)); no citation prefix such as "vgl." inside the parentheses of in-text styles (irrelevant for footnote citations, where „Vgl.“ is written in the footnote).
- `cite(form: "year")` and `form: "author"` drop the page locator. Use the normal or `prose` form.
- In `.bib` files, `institution` of reports and theses is not passed to the CSL styles here; use `publisher` (IEEE prints it either way). `@software` entries print a stray comma; use `@manual` with `edition` for the model version of AI tools.
- `eprint` fields (arXiv identifiers) are not printed; the arXiv DOI still identifies the preprint.
- Hyphens in the `number` field are printed as ranges (`800-92` becomes 800–92); report numbers go into `type` instead.
- A reference followed by a hyphen is read as part of the label (`@w3c-Empfehlung`); write `@w3c\-Empfehlung`.
- CSL note styles (automatic footnotes) render `prose` citations incorrectly and cannot add „Vgl.“ selectively; the template uses explicit footnotes with an in-text CSL style instead.
- `shortjournal` and `version` are not passed to CSL; journal abbreviations (general guideline 2.6) go into `journaltitle`, AI model versions into `edition`.
- Bibliography entries are not separate elements; layout per entry (hanging indent, gaps between letters) needs the show rule and the split bibliographies described above.
- HTML export, used by `tests/run.sh` to read the rendered text, is experimental in Typst 0.15 and omits grids (signature lines, abbreviation list, title page rows) and `align`; those parts are checked in the PDF.
- The word count (wordometer) sees the content before layout: citations and `context` content are not counted, each reference (`@key`) counts as one word. It is close to a word processor's count but not identical.
- Typst's math font (New Computer Modern Math) differs from Times New Roman.
- Characters missing from the body font, such as ◐ in Times New Roman, are set in Typst's bundled fallback font (Libertinus Serif) without a warning. The font is embedded and PDF/A stays valid, but the glyph style differs.
- PDF/A export cannot embed PDF files as images ("embedding PDFs is currently not supported in this export mode"). PDF/A-2b stays the default because the guideline asks for output close to PDF/A (5.10.2, p. 31). `scripts/pdf-to-svg.ps1`/`.sh` convert one PDF page with Typst's own SVG export, so no further tool is needed. The result is vector graphics at the original page size, but text becomes outlines (not searchable), and form field values and other annotations are not converted: forms must be flattened first (print to PDF). An embedded or converted page does not keep a cryptographic PDF signature; such files have to be submitted separately if required.

## Versions

| Tool | Version | Pinned in |
|---|---|---|
| Typst | 0.15.1 | `scripts/typst.lock` (with SHA-256 per platform) |
| FOM CSL styles | written for this template (2026-10-24) | `template/styles/it-footnote.csl`, `it-harvard.csl`, `it-ai.csl`, `general-footnote.csl`, `general-harvard.csl`, `general-ai.csl` |
| IEEE CSL style | CSL styles repository commit `b6f9ca4` | `template/styles/ieee-de.csl` (derived copy) |
| glossarium | 0.5.10 | `template/lib.typ` |
| wordometer | 0.1.6, the latest on Typst Universe (2026-10-24) | `template/lib.typ`, word count of the text part |
| lilaq / zero / timeliney | 0.6.0 / 0.7.1 / 0.4.0 | `chapters/03-implementation.typ` (example only); lilaq 0.6.0 bundles zero 0.6.1, both share the number format set with `set-num` (output checked identical after the update from 0.6.1) |
| typstyle (formatter, CI) | 0.15.2 | `.github/workflows/build.yml` |
| Tinymist (VS Code preview) | 0.15.x, recommended in `.vscode/extensions.json` | not pinned; the extension updates itself |
| veraPDF (verification only) | 1.30.3 | not part of the template |
