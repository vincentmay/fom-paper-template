# Verification report

Date: 2026-10-23, revised the same day after two external reviews (build script output path, citation style, synthetic bibliography; then PDF images, logo, declaration, title page and optional lists), on 2026-10-24 after a review against the FOM guidelines and two submitted FOM papers (citation style, declaration, abbreviation order, algorithms, packages), and again on 2026-10-24 after collecting every FOM requirement from the online campus ([requirements.md](requirements.md): both guidelines, paper types, citation styles, scope and checks), and once more on 2026-10-24 after a review of the template's structure and names. Scope: the template (`template/`), the synthetic example paper, the tests and the setup/build scripts at the commit that last changed this report. Requirements: the documents listed in [requirements.md](requirements.md#documents), read locally and not in Git; page references are printed page numbers.

This report states what was checked and how. It is not a confirmation of FOM conformity and says nothing about the scientific quality of a paper.

## Environment

| Item | Value |
|---|---|
| Machine | Windows 11 Pro 10.0.26300, x86_64 |
| Shells | Windows PowerShell 5.1, Git Bash |
| Typst | 0.15.1 (`9dfd3a08`), installed by `scripts/setup.ps1` |
| Packages | glossarium 0.5.10, lilaq 0.6.0, zero 0.7.1, timeliney 0.4.0 (and their dependencies cetz 0.4.1, elembic 1.1.1, oxifmt 1.0.0, tiptoe 0.4.0, zero 0.6.1 inside lilaq) |
| Inspection tools (not part of the template) | veraPDF 1.30.3, poppler/xpdf `pdffonts`/`pdfinfo`/`pdftotext`/`pdftoppm`, pdfplumber 0.11.7 for measurements, typstyle 0.15.2 |

## Results

### Review of 2026-11-18: measuring pass against the FOM documents

Every number the IT guideline (Version 1.4), the general guideline and their samples (IT Anhang I and II, Abbildung 7, the tables of 5.6, the declaration and Sperrvermerk of 7.2; general Anhang 3–8) state or show was measured in the documents' own PDFs and in the template's rendered PDFs (PyMuPDF, positions in mm), for both guidelines, Times New Roman and Arial, a paper and a thesis. Each value is recorded with its source and the measured result in [requirements.md, Measured layout](requirements.md#measured-layout) (M1–M21); where a document gives no number, the row says so and names the FOM sample the template follows.

**Fixed.** Line spacing is Word's „1,5 Zeilen“ (20.7 pt at Times New Roman 12 pt, as in the general guideline itself; before 18 pt), with Word's line model for paragraph, heading and caption spacing; the header line starts 2 cm below the edge (Word's header distance; before the baseline); footnotes single-spaced with the separator (50.8 mm × 0.6 pt), indent (5 mm) and distances of the general guideline's pages; table of contents indents and spacing, list markers and indents, table rules (IT 5.6) and grid (general Anhang 6), caption, table and source distances (general Anhang 5–6), formula spacing (general 1.2 no. 7), bibliography indents and group distances (IT Anhang II, general Anhang 7), title pages (IT Anhang I to 0.01 mm, general Anhang 3), declaration and Sperrvermerk signature positions. Tables longer than a page repeat their title with „(Fortsetzung)“ and their header row (IT 5.6). The look of two submitted LaTeX papers is offered as four settings, off by default (`header-rule`, `toc-bold-chapters`, `small-captions`, `italic-authors`). A title page with many rows (a team plus module rows) shrinks its large gaps instead of running onto a second page.

**Not reachable.** The IT guideline's „ungefähr 37 Zeilen“ and „60 Zeichen“ per line: with 12 pt, 1.5 lines and its margins a page has 32.5 lines of about 85 characters, as the general guideline itself; the explicit settings win.

**Check.** `tests/run.sh`, `scripts/build.ps1` and `scripts/build.sh` without warnings, `typstyle --check` 0.15.2. The example, the test documents and the measuring documents were rendered and inspected; both ported papers were rebuilt ([parity report](parity-report.md)).

### Review of 2026-11-17: parity with two submitted papers

Two papers submitted in 2026 (a group Projektarbeit and a Große Seminararbeit) were rebuilt from their LaTeX sources with MiKTeX LuaLaTeX and Biber and ported to the template; originals and ports were compared by rendered pages and by the geometry of every text line (PyMuPDF 1.28.2). The method, every difference, its classification and the rule behind it are in the [parity report](parity-report.md). Thirteen template problems were fixed (line spacing with Arial, right margin, list spacing, TOC filter, long tables, table lines, CSL comma, BOM in `.bib` files, a false footnote warning, caption spaces among them) and four settings added (`font: "Arial"` sizes, `glossary`, `back-matter`, `bibliography-here()`).

**Check.** `tests/run.sh` (with new cases in `it-footnote`, `it-harvard`, `it-expose` and `it-ieee` for the footnote overflow, Arial, glossary, back-matter order, editor-less conference paper, byte order mark, in-text bibliography, unnumbered heading and long table), `scripts/build.ps1` without warnings, `typstyle --check` 0.15.2. The example and all test PDFs were rendered and inspected; the regression cases were confirmed to fail with the previous template where they test a fix (false footnote warning, BOM).

### Review of 2026-10-24: structure and names

**Changes.** `template/lib.typ` kept `paper` and re-exports the manuscript elements, which moved to `template/components.typ`; helpers used by several modules (settings state, plain text of content, search for a labeled element) moved to `template/util.typ`, replacing two copies each in `lib.typ` and `checks.typ`. The CSL styles moved to `template/styles/`, `bib.typ` became `bibliography.typ`. Guideline-dependent rules that were tested by comparing guideline names, or derived from an unrelated field (the source line also decided list titles and formula indentation), are now fields of the profiles in `template/guidelines.typ`, including the required title page fields and the rules of the document checks. The checks read the settings, the profile and the bibliographies once and pass them as one dictionary; a document that does not apply `paper` gets a clear error instead of checks that silently skip. Names were made consistent: test documents by guideline and style or paper type (`citations` became `it-footnote`, `options` `it-ieee`, `expose` `it-expose`, `thesis-it` `it-bachelor-thesis`, `thesis-general` `general-master-thesis`), appendix files numbered like chapters, `docs/decision.md` became `docs/decisions.md`, `docs/VORLAGENPRUEFUNG.md` `docs/research-report.de.md`. Unused code was removed (a title page argument, a profile name field, ignore patterns for files the project never creates). Two latent faults were fixed: references inside text marked `<no-wc>` were still counted, and a figure without caption stopped the build with the general guideline.

**Check.** Before the changes, every page of the example and of the eight test documents was rendered to PNG at 50 dpi and the findings of the document checks were saved (81 pages, 9 findings files). After the changes all 90 files are byte-identical. `tests/run.sh` (88 expectations), `scripts/build.sh`, `scripts/build.ps1`, `typstyle --check` and veraPDF (PDF/A-2b, example and all test PDFs) pass.

### Review of 2026-10-24: all FOM requirements

**Sources.** The campus (oc-digital.de) was read in a browser with a student account, read-only: library guidelines, exam forms, exam regulations, AI pages, FAQ, thesis pages, and the Moodle courses of the modules with written work. 35 campus files were downloaded to a temporary folder outside Git; the study app's complete export of the campus (95 documents) was then used to check coverage, and every downloaded campus document has the same SHA-256 as in that export. The module descriptions of the written modules other than UX- und Webtechnologien could not be retrieved: the campus answered every request to its module description service with HTTP 404, also through its own button, at 09:13, 09:15 and again at 13:45.

**Findings and changes.** The main findings were: the IT and the general guideline differ in many formal points and the module lecturer or first examiner chooses between them; the general guideline was revised on 13.05.2026 (thesis scope now per module description); Bachelor theses registered after 01.03.2026 have 6.000–12.000 words (RPO § 30); the declaration is confirmed at registration and need not be attached with the general guideline; module descriptions and task sheets set scope in words. The template now has the settings `guideline`, `paper-type` and `word-limit`, six CSL styles (IT footnote, IT Harvard, IT AI, general footnote with Stichwort, general Harvard, general AI) plus IEEE, guideline-dependent order, captions, source lines, Sperrvermerk, declaration and bibliography layout, and new document checks for the rules listed in the README. The decisions are in [decisions.md](decisions.md#guidelines-and-citation-styles), every rule with its test in [requirements.md](requirements.md#matrix).

**Test documents.** `tests/run.sh` builds eight documents, together covering every paper type and every citation style of both guidelines:

| Test | Guideline | Style | Paper type | Checked in particular |
|---|---|---|---|---|
| `it-footnote` | IT | footnote | Projektarbeit, group | footnote forms, AI in the text, source as footnote, declaration per author, six deliberate mistakes |
| `it-ieee` | IT | IEEE | Große Seminararbeit, English | Sperrvermerk after the title page, two-sided, two algorithms with list, form as declaration |
| `it-harvard` | IT | Harvard | Kleine Seminararbeit | „(vgl. Name, Jahr, S. x)“, source in parentheses, citation in a footnote reported |
| `it-expose` | IT | footnote | Exposé | minimal document, word count note |
| `it-bachelor-thesis` | IT | footnote | Bachelor-Thesis | title page after Anhang I, Sperrvermerk, RPO word limit reported |
| `general-footnote` | general | footnote | Große Seminararbeit | title page after Anhang 3, Stichwort, letter groups, Internetquellen, Quelle line, formula caption, Sperrvermerk before the text, no declaration, seven deliberate mistakes |
| `general-harvard` | general | Harvard | Hausarbeit | Harvard citation, „Quelle: Eigene Darstellung“, citation in a footnote reported |
| `general-master-thesis` | general | Harvard | Master-Thesis | title page after Anhang 4, missing degree reported |

The tests compare 88 expected strings and findings; all pass. Title page rows are grids, which Typst's HTML export omits, so they were checked in the rendered pages.

**Inspection.** All pages of the example (19) and of the eight test documents (62) were rendered at 45–60 dpi and inspected as contact sheets. The title pages were compared with the samples of IT Anhang I, general Anhang 3 and 4 (rendered from the guidelines), the bibliography with general Anhang 12 and the footnote examples in 3.2, the declaration with IT 7.2. Measured with PyMuPDF in `general-footnote`: hanging indent of bibliography entries 28.3 pt (1.00 cm; it was 18 pt, Typst's 1.5em, before the fix), gap between entries 6 pt, extra gap between initial letters about 22 pt. The declaration wording was compared word for word with the campus page „KI in Prüfungen“, IT 7.2 and general Anhang 8: identical.

**Word count.** For the example the template counts 634 words in the text part; a count of the prose lines in the chapter sources gives 631. The difference comes from headings and references.

**PDF/A.** veraPDF 1.30.3: PASS for PDF/A-2b for the example and all eight test PDFs.

### Review of 2026-10-24: FOM conventions

The reference material was the IT guideline, the general guideline and two FOM papers submitted in 2026 (a project report and a seminar paper; not in Git). The papers were treated as the picture of what examiners receive, not as error-free.

| Finding | Change | Checked by |
|---|---|---|
| Both papers cite in footnotes (`Vgl. Nachname, V., Jahr, S. x.`) with an alphabetical author-year bibliography; the template defaulted to IEEE and called footnote styles untested. | FOM footnote citation is the default (`template/fom.csl`, now `it-footnote.csl`, written as `#footnote[Vgl. @key[S.~12].]`); IEEE stays available with `citation-style: "ieee"`. | `tests/run.sh`; example rendered and compared with the papers |
| Year suffixes: hayagriva#330 still open in Typst 0.15.1. | Build warning for cited works with the same first author and year; metadata unchanged. | `tests/run.sh` (warning present, letters reproduced as wrong); negative test on the example |
| Declaration was a red placeholder. | Default last page with the wording of guideline 7.2 and lines „(Ort, Datum)“, „(Eigenhändige Unterschrift)“; one page per author in group work. | Wording compared word for word with the text extracted from the guideline PDF (pp. 40–41): identical. Rendered and compared with both papers. |
| Abbreviation list sorted by key (CSV, MQTT, RFC, AP). | Sorted by short form: AP, CSV, MQTT, RFC. | Example rendered |
| No algorithms (5.9.1). | `figure(kind: "algorithm")` with caption above, line numbers and Algorithmenverzeichnis when used. | Example and options test rendered; reference check covers algorithms |
| zero 0.6.1 outdated. | zero 0.7.1; the other pinned packages were already the newest on Typst Universe (index of 2026-10-24). | Example PDF before and after rendered at 60 dpi: all 18 pages pixel-identical, including the lilaq chart that uses zero 0.6.1 internally |
| Footnotes justified, number inline. | Ragged right, number in its own column, as in both papers and recommended by the general guideline. | Measured, see below |

The rest of the layout was re-checked against the guideline (title page fields per 5.1 and Anhang I, front matter order and roman numbering, spacing in 5.2–5.3, caption positions, appendix numbering, confidentiality notice, KI-Verzeichnis after the bibliography, prompt appendix). One addition was made: with a confidentiality notice the title page shows „Sperrvermerk beachten!“ (7.2). Deliberate interpretations, such as one combined bibliography instead of a separate „Internetquellen“ section and et al. from four authors, are listed in [decisions.md](decisions.md#interpretations-of-the-guidelines).

### Citations (IT guideline, footnote style)

Rendered output of the example and of `tests/it-footnote.typ` (text from Typst's HTML export and from `pdftotext`):

| Case | Output |
|---|---|
| Paraphrase with page | `Vgl. Mustermann, E., 2024, S. 47.` |
| Direct quote | `Mustermann, E., 2024, S. 58.` |
| Page range | `Vgl. Mustermann, E., 2021, S. 23–25.` |
| Several sources | `Vgl. Alpha, A. et al., 2022, S. 12; Beispiel, M., Muster, L., 2023, S. 104–107.` |
| Four authors / three authors | `Alpha, A. et al.` / `Satzmuster, R. K., Probe, C. M., Testfall, J.-P.` |
| Online source with and without date | `Vgl. Beispielorganisation e.V., 2025, o. S.` / `Vgl. Beispielblog, o. J., o. S.`; in the bibliography `<URL> [Zugriff am 20.10.2026]` |
| Section locator | `Vgl. Gerhards, R., 2009, Abschn. 6.2.1.` |
| Bibliography entries | e.g. `Mustermann, Erika (2024): Plausibilitätsprüfung von Sensordaten in kleinen Messnetzen, in: Zeitschrift für Beispielinformatik, 12 (2024), Nr. 3, S. 45–67`; sorted by first author and year, without final period, DOI as link |
| AI tool | in the running text `(Anthropic, 2026)` (IT 6.2.4; until this revision a footnote `Vgl. Anthropic, 2026.`); KI-Verzeichnis `Anthropic. (2026). Claude Opus 5.5 (Modellkennung claude-opus-5-5, genutzt über Claude Code) [Großes Sprachmodell]. (https://www.anthropic.com/claude)`, the form of the example in 6.2.4 |
| Same first author and year, cited in reverse order | `Zeta …` gets 2024a and `Alpha …` 2024b although Alpha is listed first: the known engine bug, reported by the build as `warning: same first author and year (muster 2024)` |
| English (`lang: "en"`), scratch document | `pp.`, `ed.`, `no.`, `n.d.`, `[accessed 10/23/2026]`; citations unchanged |
| IEEE (`tests/it-ieee.typ`) | `[1, Sect. 6.2.1]`, KI-Verzeichnis in APA with `(Anthropic, 2026)` |

Comparison with the two papers, side by side at 110 dpi: footnote form and layout (number column, hanging lines, single spacing), bibliography form (`Nachname, Vorname (Jahr): Titel, in: …`) and the declaration page (wording, two signature lines) match. Differences that remain: the papers use sans-serif fonts and other heading sizes (outside the guideline's defaults), and the seminar paper adds blank lines between initial letters in the bibliography, which the general guideline describes and the template does not implement.

### Tests

See the table in [the review above](#review-of-2026-10-24-all-fom-requirements). `scripts/build.sh`, `scripts/build.ps1`, `tests/run.sh` and `typstyle --check` (0.15.2) passed on this machine for the final commit of the review; the example builds with two notes (word count, online source) and no warnings.

### Setup and build on Windows

- `scripts/setup.ps1` downloaded Typst 0.15.1, verified the SHA-256 from `scripts/typst.lock` and installed it to `.tools/`; a second run detected the existing installation.
- `scripts/build.ps1` (PowerShell 5.1) and `scripts/build.sh` (Git Bash) both build the example without errors, warnings or notes (re-checked 2026-10-24); a citation injected into running text is reported by both scripts.
- Build time of `typst compile main.typ` for the 20-page example: about 1 s for a warm single run (2026-10-24); the earlier measurement for 18 pages was a median of 0.69 s over 5 runs.
- Output paths, tested with both scripts on 2026-10-23: default (from the repository root and from another directory: always `build/main.pdf` in the repository), a plain file name, a path into new nested directories, an absolute path, and a relative path from another directory. All succeed; `build.sh --output` without a value stops with a message.
- Not tested interactively: the Tinymist live preview in VS Code. Its configuration (`.vscode/`) is in place, but the preview itself was not opened.

### PDF images, logo and declaration form (2026-10-23)

A review found that the documented `logo: image("private/fom-logo.pdf", width: 6cm)` fails in the default PDF/A-2b build with `embedding PDFs is currently not supported in this export mode`. Reproduced with Typst 0.15.1 for PDF/A-2b, A-3b and A-4; a build without `--pdf-standard` embeds the PDF. Tests after the fix:

- `scripts/pdf-to-svg.ps1` (PowerShell 5.1) and `scripts/pdf-to-svg.sh` (Git Bash) converted a locally stored PDF logo (in the git-ignored `private/`, not committed) to SVG. The title page built with the SVG logo passes veraPDF PDF/A-2b and looks the same as a non-PDF/A build that embeds the original PDF. The SVG contains vector paths; text in it becomes outlines.
- Both scripts handle a directory and file name with spaces and umlauts, a custom output path and `-Page`/`--page`; a missing file or page fails with a message.
- Form fields: a synthetic one-page AcroForm with a filled text field lost the field value when converted, because Typst converts page content only. After flattening the same form with PDFium (`FPDFPage_Flatten`) the value survived. The recommended user step, *Print to PDF* in a PDF viewer, is documented but not verified (a headless Edge print produced only an empty page).
- `full-page(...)`: the synthetic A4 test form in `tests/it-ieee.typ` is placed at 1:1 scale; no blank page is added before it, and it carries no page number.
- `signature-lines()`: rendered empty, with place and date, below a confidentiality notice and, since 2026-10-24, under the default declaration with the author's name in group work. No signature image of a real person was used.

### Test paper with real sources (2026-10-23)

A complete German test paper (34 pages, 13 open sources) was written with the template in a separate local folder; it is not part of this repository. It found four template problems, fixed then: a listing caption separated from its listing, the locator note listing appendix citations, `build.ps1` printing `RemoteException` for blank error lines, and missing authoring pitfalls in the guide. That paper used IEEE and was not rebuilt with the new default.

### Linux and macOS

**Not verified by an actual run.** No Linux or macOS machine, WSL or Docker was available, and the GitHub Actions workflow had not run (see [CI results](#ci-results)).

What was checked on 2026-10-23: `scripts/setup.sh` was run in Git Bash with `uname` overridden for Linux x86_64, Linux aarch64, macOS x86_64 and macOS arm64 and installed a binary of the expected type each time. `scripts/build.sh` and `tests/run.sh` use only features available in macOS's bash 3.2 and BSD tools (no-break spaces are replaced with `printf` bytes, not GNU `sed` escapes). Running the binaries, the fonts and the tests on these systems remains untested.

### PDF properties (`docs/example-paper.pdf`)

| Requirement (guideline 5.10.2, p. 31) | Result |
|---|---|
| Fonts embedded | All 7 fonts embedded as subsets: Times New Roman (regular, bold, italic), New Computer Modern Math, Arial (regular, bold; from the SVG figure), DejaVu Sans Mono |
| Not protected, searchable, extractable | Not encrypted; text extraction with `pdftotext` works, including umlauts |
| Close to PDF/A | veraPDF 1.30.3: **PASS** for PDF/A-2b (example, `tests/it-ieee.pdf`, `tests/it-footnote.pdf`; 2026-10-24) |
| Additional | A4, 19 pages, tagged PDF, title and author in metadata |

PDF/A-2a and PDF/UA-1 were also tried on 2026-10-23; Typst refuses them until every image and equation (including inline math) has alternative text, so they are not the default.

### Measured layout

Measured with PyMuPDF on 2026-11-18 in the example and the test documents; the FOM values and their sources are in [requirements.md, Measured layout](requirements.md#measured-layout).

| Rule | Measured |
|---|---|
| Margins 4/2/4/2 cm (IT 5.2.1, general 1.2 no. 9) | text 40.00–190.02 mm; justified lines end at the margin (hyphens and punctuation included) |
| Header 2 cm from the top edge, page number centred | header line top 20.00 mm, page number centred on the text block at 115.00 mm |
| Text 12 pt, „1,5-zeilig“ | baseline distance 7.30 mm (20.7 pt); Arial 11 pt 18.97 pt, 11.5 pt 19.84 pt |
| Paragraph spacing 0/6 pt | 26.7 pt between the last and first baseline of two paragraphs |
| Footnotes 10 pt (Arial 9.5 pt), single-spaced | 11.5 pt baseline distance; number at 40.00 mm, text at 45.00 mm; separator 50.8 mm × 0.6 pt, 5.34 mm to the first baseline; last footnote ends at 277.00 mm |
| Table of contents | numbers at 0 / 3.88 / 7.75 / 11.62 mm, text at 7.75 / 15.50 / 23.25 / 31.00 mm from the margin |
| Lists | marker at the margin, text at 10 mm |
| Title page IT Anhang I | every baseline within 0.01 mm of the sample |
| Front matter roman, main text arabic from 1; declaration without page number | confirmed |

### Visual inspection

On 2026-10-24 all 20 pages of the example and all pages of both test documents were rendered and inspected as contact sheets; the pages with footnotes, the bibliography and the declaration at 110 dpi, next to the corresponding pages of the two FOM papers. Found and fixed during this process: footnote numbers and wrapped lines were not aligned like in the papers, and entries were spaced more loosely.

Earlier fixes (2026-10-23): duplicate page number in the footer, appendix sub-sections listed as „Anhang II.1“, a German date at the start of markup rendered as a list, table cells centered, 0,10 printed as 0,1, wrapped code lines under the line numbers, an unbreakable listing leaving half a page empty.

Remaining visual properties: figures and tables do not float, so a large figure can leave white space at the bottom of the previous page (seen on main page 2 before Tabelle 1). Each front-matter list starts on a new page. Widows and orphans are not checked automatically.

### Error detection

Each case was injected into a copy of the example and built with `scripts/build.sh` (2026-10-24; the PowerShell script was checked with the citation in running text):

| Injected error | Result |
|---|---|
| Unknown citation key in a footnote | Build fails: `label <…> does not exist`, with file and line |
| Reference to a misspelled label | Build fails, with file and line |
| Algorithm never referenced | Build fails: `figure never referenced: <alg-rule> (…) on page 5` |
| Single subsection (3.3.1 without 3.3.2) | Warning with title and page; build succeeds |
| Misspelled font name | Build fails on Typst's `unknown font family` warning |
| Citation in running text | `warning: citation outside a footnote: … on page 1`; build succeeds |
| `S.~12~ff.` followed by a period | `warning: double period after a citation in a footnote on page 2` |
| Two cited works by Mustermann from 2024 | `warning: same first author and year (mustermann 2024): …` |

Missing image files and figures without reference were tested on 2026-10-23 with the same result as above. The bibliography parser behind the year check was also tested on literal names (`{{Beispielorganisation e.V.}}`), name particles (`van Dijk, Jan`), quoted values and ISO dates.

### Example content

- All data, people and all sources except RFC 5424 are synthetic and marked with `note = {Synthetischer Testeintrag}` (the test bibliography `tests/it.bib` is synthetic as stated in its header). They have no DOI or ISBN; the online sources use example.org (RFC 2606). One synthetic book was moved from 2024 to 2021 so that the example build stays free of the year-suffix warning.
- RFC 5424 was checked against the original on rfc-editor.org (2026-10-23).
- The declaration wording is the text printed in the IT guideline, section 7.2; it is not signed and has no place or date.
- The example text was written with Claude Opus 5.5 in Claude Code; this is declared in its KI-Verzeichnis and prompt overview.

### Code quality

- All Typst files are formatted with typstyle 0.15.2 (`--check` passes locally on every commit of this revision).
- Tool versions are pinned: Typst with per-platform checksums, packages by version, GitHub Actions by commit SHA, typstyle by version and checksum.
- The legacy problems listed in the research report do not recur: figure captions are below figures, DOIs are printed, the AI tool has an exact model version, missing labels fail the build.

## CI results

The workflow (`.github/workflows/build.yml`: build, `tests/run.sh` and PDF-to-SVG conversion on Windows, Linux and macOS, typstyle check) had not run when this report was written, so no CI result exists for this revision; everything above was run locally on Windows.

## Not verified

- Tinymist live preview (configured, not opened).
- Any actual run on Linux or macOS, including `tests/run.sh`; Windows on ARM.
- Zotero/Better BibTeX export; the bibliography parser of the year check was tested on hand-written entries in that format only.
- Typst's HTML export, used by the tests, is experimental; a future Typst version may change its markup.
- Whether examiners accept the interpretations in [decisions.md](decisions.md#interpretations-of-the-guidelines), and the module descriptions that could not be downloaded (Exposé, Thesis, Seminararbeiten).
- Compliance with module-specific requirements, examination regulations or individual examiner rules, and whether the examination office currently prescribes a different declaration wording.
- Correctness of citations against their sources in real papers: the build checks keys and format, not content.
