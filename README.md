# FOM Paper Template

A Typst template for written FOM papers, from Projektarbeit and kleine/große Seminararbeit, Hausarbeit and Exposé up to the Bachelor and Master thesis, written mainly in German and delivered as PDF/A. It implements both FOM guidelines for written papers, selected with one setting:

- `guideline: "it"`: *Leitfaden zur Gestaltung wissenschaftlicher Arbeiten* of the Hochschulbereiche IT-Management and Ingenieurwesen (version 1.4, March 2024), with footnote citation (`Vgl. Nachname, V., Jahr, S. 12.`), short reference in the text (Harvard) or IEEE;
- `guideline: "general"`: *Leitfaden zur formalen Gestaltung von Seminar- und Abschlussarbeiten* (Stand Januar 2024) for Wirtschaft & Management, Gesundheit & Soziales and Recht, with footnote citation including the Stichwort (`Vgl. Theisen, M. R., Wissenschaftliches Arbeiten, 2021, S. 179.`) or Harvard.

The guideline determines the order of the parts, title page, caption positions and source lines, the Sperrvermerk, the bibliography layout, the citation of AI tools and whether the declaration of independent work is attached; the paper type determines the title page variant and the default scope. Build checks report the guideline rules a computer can check: scope in words, citation placement, footnote form, source lines, Stichwort, title page fields, references to figures and more. Every rule, its source and its test are listed in **[docs/requirements.md](docs/requirements.md)**.

```typ
#show: paper.with(
  guideline: "it",
  paper-type: "projektarbeit",
  citation-style: "footnote",
  word-limit: (2700, 3300),
  title: [...],
  ...
)
Ein Satz mit sinngemäßer Übernahme#footnote[Vgl. @mustermann2024plausibilitaet[S.~47].].
```

**[Example PDF](docs/example-paper.pdf)** · **[Anleitung für Schreibende (Deutsch)](docs/user-guide.de.md)** · [Requirements](docs/requirements.md) · [Technical decisions](docs/decisions.md) · [Verification report](docs/verification-report.md) · [Parity report](docs/parity-report.md)

**Unofficial.** This is a community template, not provided, checked or endorsed by the FOM Hochschule. Requirements of the module, the examiners and the examination office take precedence; this template does not claim full conformity with any FOM rule set. Wirtschaftspsychologie (APA 7) is not supported. A successful build says nothing about whether sources are cited correctly.

## Quick start

### Windows

1. Install [VS Code](https://code.visualstudio.com/) and open this folder. Accept the recommended **Tinymist** extension; open `main.typ` and press `Ctrl+K V` for a live preview.
2. Install the pinned Typst version locally (no admin rights) and build the PDF:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts/setup.ps1
   powershell -ExecutionPolicy Bypass -File scripts/build.ps1
   ```

   The PDF is written to `build/main.pdf`. `scripts/build.ps1 -Watch` rebuilds on every save.

Alternatively, `winget install Typst.Typst --version 0.15.1` installs Typst system-wide; the build script uses it when `.tools/` is empty.

### Linux and macOS

```sh
scripts/setup.sh    # needs curl and tar with xz support
scripts/build.sh    # or: scripts/build.sh --watch
```

The default font is Times New Roman, which macOS includes. On Linux, install it (Debian/Ubuntu: `ttf-mscorefonts-installer`) or set another font in `main.typ`; the build fails with a warning if the configured font is missing instead of silently substituting it.

The first build downloads the pinned Typst packages (about 2 MB) from Typst Universe; later builds work offline.

## Project layout

| Path | Content |
|---|---|
| `main.typ` | Entry point: title page data, settings, chapter order |
| `chapters/`, `appendix/` | Manuscript text (German example content) |
| `references.bib`, `ai-tools.bib` | Bibliography and AI tools in BibLaTeX format, e.g. exported from Zotero |
| `abbreviations.yaml` | Abbreviations, referenced as `@key` in the text |
| `figures/`, `data/`, `code/` | Images, data files, source code included in the paper |
| `template/` | Reusable layout: `paper` (`lib.typ`, the only file the manuscript imports), elements for the manuscript (`components.typ`), guideline profiles and paper types (`guidelines.typ`), title page, bibliography layout, document checks, labels, CSL styles (`styles/`); see [Template structure](docs/decisions.md#template-structure) |
| `scripts/` | Setup and build scripts, PDF-to-SVG conversion, pinned Typst version (`typst.lock`) |
| `tests/` | `run.sh` compiles eight test documents, named after guideline and citation style or paper type (`it-footnote.typ`, `general-master-thesis.typ`, ...), and checks their text and findings |
| `docs/` | Requirements matrix, technical decisions, verification report, parity report (two submitted papers rebuilt with the template), German author guide, example PDF, original German research report |

To start a new paper, create a repository from this template, set the values in `main.typ` (section 1 of the author guide explains how to take them from the module's task description), replace `chapters/`, `appendix/` and the bibliography files, and keep `template/` and `scripts/` unchanged unless the layout needs to change.

## Build checks

`scripts/build.ps1` and `scripts/build.sh` compile `main.typ` to PDF/A-2b and fail on:

- Typst errors: unknown citation keys, references to missing labels, missing images or data files, syntax errors, settings the guideline does not allow (e.g. IEEE with the general guideline, a thesis with several authors);
- Typst warnings, for example a missing font (override with `-AllowWarnings` / `--allow-warnings`);
- figures, tables, listings, algorithms or formulas that are not labeled or never referenced in the text.

They print warnings for rules of the selected guideline, each naming its source: a text part outside `word-limit`; citations in the running text with footnote styles or in footnotes with in-text styles; AI tools cited in a footnote with the IT guideline or without a prompt appendix; missing or IT-incompatible source lines of figures; uncaptioned formulas, footnotes without capital letter or final period, unordered sources in a footnote, missing Stichwort, missing chapter introductions and figures at a section start with the general guideline; missing title page fields; group work without `#authored-by`; a subsection without siblings; a double period after a citation; references after the referenced figure; cited works with the same first author and year, because Typst 0.15 may assign the letters (2024a, 2024b) in citation order instead of bibliography order ([hayagriva#330](https://github.com/typst/hayagriva/issues/330)).

Notes list the word count and pages of the text part, citations without page locator, online sources that must also be submitted as files in the ZIP archive, and tables longer than a page, which repeat title and header row (IT guideline 5.6) but are better split (7.4).

PDF/A output cannot embed PDF files as images. Use SVG or PNG for figures and logos, and convert a PDF page once with `scripts/pdf-to-svg.ps1 file.pdf` or `scripts/pdf-to-svg.sh file.pdf`, which uses the pinned Typst. The [author guide](docs/user-guide.de.md) covers logos and declaration forms.

## Development

Code, identifiers, configuration keys and developer documentation are in English; manuscript content and generated document labels are German by default (English labels via `lang: "en"`). See [AGENTS.md](AGENTS.md) for conventions. Format Typst files with [typstyle](https://github.com/typstyle-rs/typstyle) (VS Code formats on save via Tinymist). Run `tests/run.sh` (Git Bash on Windows) after changing `template/`. The CI workflow builds on Windows, Linux and macOS, runs the tests and checks formatting.

## License

[MIT](LICENSE), except `template/styles/ieee-de.csl`, which is derived from the CSL project's `ieee.csl` and stays under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). No code was copied from earlier templates. The declaration text and the Sperrvermerk are the wordings printed in the FOM guidelines, reproduced so that they can be submitted unchanged; they are not covered by the license. The FOM logo, official forms and the guidelines themselves are intentionally not included.
