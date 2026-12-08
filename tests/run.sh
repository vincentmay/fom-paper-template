#!/usr/bin/env bash
# Compiles the test documents to PDF/A and checks their rendered text and the
# findings of the document checks. The documents are named after guideline
# and citation style or paper type (it-footnote, general-master-thesis, ...);
# together they cover every paper type, both guidelines and every citation
# style the template offers. Run after scripts/setup.sh (or setup.ps1, then
# in Git Bash):
#   tests/run.sh
# The text is taken from Typst's HTML export with the tags removed and
# no-break spaces replaced; HTML export omits grids (e.g. signature lines and
# the detail rows of the title page), which are checked in the PDF.
set -euo pipefail
export MSYS_NO_PATHCONV=1
cd "$(dirname "$0")/.."
source scripts/find-typst.sh
mkdir -p build/tests
failures=0

fail() {
  echo "FAIL: $*" >&2
  failures=$((failures + 1))
}

# Compiles tests/$1.typ to PDF/A-2b without warnings and extracts its text
# and findings.
run() {
  local name="$1" diagnostics
  diagnostics="$("$typst" compile --root . "tests/$name.typ" "build/tests/$name.pdf" --pdf-standard a-2b 2>&1)" ||
    { echo "$diagnostics"; fail "$name: compile error"; return; }
  [ -z "$diagnostics" ] || { echo "$diagnostics"; fail "$name: compiler warnings"; }
  "$typst" compile --root . --features html --format html "tests/$name.typ" "build/tests/$name.html" 2> /dev/null
  sed -e 's/<[^>]*>//g' -e 's/&lt;/</g; s/&gt;/>/g; s/&amp;/\&/g' -e "s/$(printf '\302\240')/ /g" \
    "build/tests/$name.html" > "build/tests/$name.txt"
  "$typst" eval --root . --in "tests/$name.typ" --format yaml --input checks=/template/checks.typ \
    'import sys.inputs.checks: findings; findings()' > "build/tests/$name.findings"
}

# Fails unless the text (or findings) of test $1 contain $2 exactly $3 times
# (default: at least once).
expect() {
  local name="$1" file="build/tests/$1.txt" pattern="$2" count
  case "$pattern" in finding:*) file="build/tests/$name.findings" pattern="${pattern#finding:}" ;; esac
  count="$( (grep -o -F -- "$pattern" "$file" || true) | wc -l | tr -d ' ')"
  if [ -n "${3:-}" ]; then
    [ "$count" -eq "$3" ] || fail "$name: expected $3 × '$pattern', found $count"
  else
    [ "$count" -gt 0 ] || fail "$name: missing '$pattern'"
  fi
}

# Fails unless the last occurrence of $2 in the text of test $1 comes before
# the last occurrence of $3 (past the table of contents).
expect_order() {
  local file="build/tests/$1.txt" a b
  a="$(grep -b -o -F -- "$2" "$file" | tail -1 | cut -d: -f1)"
  b="$(grep -b -o -F -- "$3" "$file" | tail -1 | cut -d: -f1)"
  [ -n "$a" ] && [ -n "$b" ] && [ "$a" -lt "$b" ] || fail "$1: '$2' not before '$3'"
}

# IT guideline, footnote citation, Projektarbeit in a group.
run it-footnote
expect it-footnote "Vgl. Alpha, A. et al., 2022, S. 12."
expect it-footnote "Mustermann, E., 2021, S. 23–25."
expect it-footnote "Vgl. Alpha, A. et al., 2022, S. 12; Beispiel, M., Muster, L., 2023, S. 104–107."
expect it-footnote "Vgl. Satzmuster, R. K., Probe, C. M., Testfall, J.-P., 2020, S. 3."
expect it-footnote "Vgl. Beispielblog, o. J., o. S."
expect it-footnote "KI-Werkzeug im Fließtext (Anthropic, 2026)."
expect it-footnote "In Anlehnung an Gerhards, R., 2009, S. 5."
expect it-footnote "Satzmuster, Rita K., Probe, Carl M., Testfall, Jean-Pierre (2020): Ein synthetischer Beitrag mit drei Autoren, in: Beispieljournal, 7 (2020), S. 1–9"
expect it-footnote "Beispielblog (o. J.): Ein Beitrag ohne Datum, <https://example.org/blog/beitrag> [Zugriff am 20.10.2026]"
expect it-footnote "Mustermann, Erika (2021): Grundlagen der Messdatenerfassung, 2. Aufl., Musterstadt: Beispielverlag, 2021"
expect it-footnote "Anthropic. (2026). Claude Opus 5.5 (Modellkennung claude-opus-5-5, genutzt über Claude Code) [Großes Sprachmodell]. (https://www.anthropic.com/claude)"
expect it-footnote "Hiermit versichere ich" 2
expect it-footnote "finding:warning: same first author and year (muster 2024): muster2024zweiter, muster2024erster"
expect it-footnote "finding:warning: citation outside a footnote: gerhards2009syslog on page 1" 1
expect it-footnote "finding:warning: AI tool cited in a footnote: anthropic2026claude" 1
expect it-footnote "finding:warning: \"Eigene Darstellung\" for <fig-eigen>" 1
expect it-footnote "finding:warning: double period after a citation" 1
expect it-footnote "finding:warning: AI tools are cited but no appendix lists the prompts" 1
expect it-footnote "finding:note: submit these online sources as files"
expect it-footnote "finding:warning" 6
expect it-footnote "finding:error:" 0

# IT guideline, IEEE, große Seminararbeit in English with options.
run it-ieee
expect it-ieee "[1, Sect. 6.2.1]"
expect it-ieee "(Anthropic, 2026)"
expect it-ieee "List of Algorithms"
expect it-ieee "Algorithm 2: Maximum of a list"
expect it-ieee "Note the confidentiality clause!"
expect it-ieee "The following assignment contains confidential data"
expect it-ieee "Unnumbered remark" 1
expect it-ieee "finding:note: table longer than a page on page" 1
expect it-ieee "finding:warning" 0
expect it-ieee "finding:error" 0

# IT guideline, Harvard, kleine Seminararbeit.
run it-harvard
expect it-harvard "Sinngemäß (vgl. Mustermann, 2024, S. 47)."
expect it-harvard "(vgl. Alpha et al., 2022, S. 12)"
expect it-harvard "(vgl. Beispiel und Muster, 2023, S. 104)"
expect it-harvard "Abbildung 1: Abbildung mit Quelle (in Anlehnung an Gerhards, 2009, S. 5)"
expect it-harvard "KI-Werkzeug (Anthropic, 2026)."
expect it-harvard "Tina (2025): Ein Tagungsbeitrag ohne Herausgeber, in: Proceedings of the Synthetic Conference, Beispielverlag, 2025, S. 3–9"
expect it-harvard "Ordnung, Olga (2020): Ein Eintrag am Anfang einer Datei mit Byte Order Mark"
expect it-harvard "Glossar" 2
expect_order it-harvard "Übersicht der KI-Prompts" "Literaturverzeichnis"
expect_order it-harvard "Literaturverzeichnis" "KI-Verzeichnis"
expect it-harvard "finding:warning: citation in a footnote: gerhards2009syslog" 1
expect it-harvard "finding:warning" 1
expect it-harvard "finding:error" 0

# IT guideline, footnote citation, Exposé.
run it-expose
expect it-expose "Exposé"
expect it-expose "Vgl. Mustermann, E., 2024, S. 47."
# italic-authors: author names in italics (HTML keeps the emphasis).
grep -q "<em>Mustermann, E.</em>" build/tests/it-expose.html || fail "it-expose: author not in italics"
expect it-expose "Mustermann, Erika (2024): Plausibilitätsprüfung" 1
expect it-expose "Literaturverzeichnis" 0
expect it-expose "finding:note: 10 words in the text part"
expect it-expose "finding:warning" 0
expect it-expose "finding:error" 0

# IT guideline, Bachelor-Thesis with Sperrvermerk.
run it-bachelor-thesis
expect it-bachelor-thesis "zur Erlangung des Grades eines"
expect it-bachelor-thesis "Sperrvermerk beachten!"
expect it-bachelor-thesis "Die vorliegende Arbeit enthält unternehmensinterne Daten"
expect it-bachelor-thesis "Hiermit versichere ich" 1
expect it-bachelor-thesis "finding:warning: 3 words in the text part" 1
expect it-bachelor-thesis "finding:outside word-limit 6000–12000" 1
expect it-bachelor-thesis "finding:error" 0

# General guideline, footnote citation with Stichwort, große Seminararbeit.
run general-footnote
expect general-footnote "Berufsbegleitender Studiengang zum"
expect general-footnote "Seminararbeit in Beispielmodul"
expect general-footnote "Die vorliegende Abschlussarbeit enthält unternehmensinterne Daten"
expect general-footnote "Vgl. Anger, A., Bewertung, 2019, S. 12."
expect general-footnote "Berg, B., Sammelwerk, 2021, S. 15."
expect general-footnote "Vgl. Bunt, B. et al., Zeitschrift, 2017, S. 101."
expect general-footnote "Vgl. Beispiel-Chatbot, Version 2.1, Zugriff am 01.10.2026."
expect general-footnote "Quelle: In Anlehnung an Anger, A., Bewertung, 2019, S. 8"
expect general-footnote "Formel 1: Summe zweier Werte"
expect general-footnote "Anger, Anja (Bewertung, 2019): Grundlagen der synthetischen Bewertung, 3. Aufl., Musterstadt: Beispielverlag, 2019"
expect general-footnote "Berg, Bruno (Sammelwerk, 2021): Ein Beitrag in einem Sammelwerk, in: Probe, Paula, Test, Tim (Hrsg.), Handbuch der Beispiele, 2021, S. 11–29"
expect general-footnote "Schubert, Sonja von (Namenszusatz, 2020)"
expect general-footnote "Internetquellen"
expect general-footnote "Kaiser, Karla (Online, 2015): Ein synthetischer Online-Beitrag, <https://example.org/beitrag> (2015-09-30) [Zugriff 2026-10-20]"
expect general-footnote "KI-Hilfsmittelverzeichnis"
expect general-footnote "Beispiel-Chatbot, Version 2.1"
expect general-footnote "Hiermit versichere ich" 0
expect general-footnote "finding:warning: no source for <formel-summe>" 1
expect general-footnote "finding:warning: no introduction between Schluss" 1
expect general-footnote "finding:warning: sources in the footnote on page 2 are not in chronological order" 1
expect general-footnote "finding:does not start with a capital letter" 1
expect general-footnote "finding:does not end with a period" 1
expect general-footnote "finding:warning: no Stichwort (shorttitle) for: ohnestichwort2022" 1
expect general-footnote "finding:warning: section starts with a figure: <fig-anfang>" 1
expect general-footnote "finding:warning" 7
expect general-footnote "finding:error" 0

# General guideline, Harvard, Hausarbeit.
run general-harvard
expect general-harvard "Hausarbeit in Beispielmodul"
expect general-harvard "Sinngemäß (vgl. Anger, 2019, S. 12)."
expect general-harvard "(vgl. Bunt et al., 2017, S. 101)"
expect general-harvard "Quelle: Eigene Darstellung"
expect general-harvard "Anger, Anja (2019): Grundlagen der synthetischen Bewertung"
expect general-harvard "finding:warning: citation in a footnote: anger2019" 1
expect general-harvard "finding:warning" 1
expect general-harvard "finding:error" 0

# General guideline, Harvard, Master-Thesis.
run general-master-thesis
expect general-master-thesis "Master-Thesis"
expect general-master-thesis "zur Erlangung des Grades eines"
expect general-master-thesis "Hiermit versichere ich" 0
expect general-master-thesis "finding:warning: title page lacks: degree" 1
expect general-master-thesis "finding:error" 0

if [ "$failures" -gt 0 ]; then
  echo "$failures test(s) failed." >&2
  exit 1
fi
echo "All tests passed."
