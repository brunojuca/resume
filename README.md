# LaTeX resume

A multilingual one-page resume in LaTeX, with the layout kept apart from the content.

## Layout

| File                                   | What it holds                                                                                                               |
| -------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| `resume.cls`                         | All styling and the entry commands (`\resumeSubheading`, `\resumeItem`, `skills`, ...). Edit this to change the look. |
| `personal.tex`                       | Name and contact details, shared by every language.                                                                         |
| `content/en.tex`, `content/pt.tex` | The text of each language version.                                                                                          |
| `resume-en.tex`, `resume-pt.tex`   | Tiny entry points: pick language and paper size, then load the content.                                                     |

Your own `personal.tex` and `content/*.tex` are git-ignored. The repository ships `personal.example.tex`
and `content/*.example.tex` with placeholder data: the build uses them whenever your own file is missing,
and `make init` copies them to your own files to start editing.

Class options: `english` or `brazilian` (babel hyphenation and the PDF language tag),
`letterpaper` or `a4paper`.

## Build

```bash
make init     # first time: create your own files from the examples
make          # every language -> build/resume-en.pdf, build/resume-pt.pdf
make en       # just English
make watch LANG_=pt   # rebuild on save
make examples # rebuild the committed example PDFs in examples/
make clean
```

## Adding a language

1. Copy `content/en.example.tex` to `content/xx.example.tex` and translate it.
2. Copy `resume-en.tex` to `resume-xx.tex`, change the class option and `\resumeinput{content/xx}`.
3. Add `xx` to `LANGS` in the `Makefile`, add `content/xx.tex` to `.gitignore`, and run `make init`.

## ATS / machine readability

- Text only, single column, standard section names; no icons carry information.
- `glyphtounicode` plus explicit ligature mappings, so "fi"/"fl" extract as plain letters.
- PDF title, author and language metadata are set from `personal.tex`.
- Check what a parser sees with `pdftotext -layout build/resume-en.pdf -`.

Based off of [sb2nov/resume](https://github.com/sb2nov/resume), [jakegut/resume](https://github.com/jakegut/resume)

## Example output

Built from the placeholder data with `make examples`:
[English PDF](examples/resume-en.pdf) · [Portuguese PDF](examples/resume-pt.pdf)

![Resume Preview](examples/resume-en.png)
