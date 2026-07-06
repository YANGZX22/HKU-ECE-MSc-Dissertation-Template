# HKU ECE MSc Dissertation LaTeX Template

This repository provides a LaTeX template for an HKU ECE MSc final dissertation/report. It is arranged as a clean starter project: the title page, front matter, chapter structure, table/list formatting, example references, and example figure are already wired together.

Chinese documentation is available in [README.zh-CN.md](README.zh-CN.md).

## Features

- A4 dissertation layout with 12 pt Times-style text
- Double line spacing and matched page margins
- Title page, abstract, declaration, acknowledgement, table of contents, list of tables, and list of figures
- Chapter headings in the form `CHAPTER N  TITLE`
- Per-chapter numbering for equations, figures, and tables
- IEEE-style bibliography via `IEEEtran.bst`
- Example chapter skeletons under `sections/`
- Example figure usage in Chapter 5
- Local privacy placeholders for student name and student number

## Project Structure

```text
.
├── main.tex                  # Main LaTeX entry point
├── Bib.bib                   # Example BibTeX database
├── sections/                 # Chapter files
│   ├── section_1.tex
│   ├── section_2.tex
│   ├── section_3.tex
│   ├── section_4.tex
│   ├── section_5.tex
│   └── section_6.tex
├── figures/
│   └── examplefigure.pdf     # Sample figure used by section_5.tex
├── texcount.pl               # Local word-count helper
├── .latexmkrc                # latexmk helper configuration
└── README.md
```

## Quick Start

Install a LaTeX distribution such as TeX Live or MacTeX, then run:

```bash
latexmk -pdf main.tex
```

The output PDF will be generated as `main.pdf`.

To clean generated files:

```bash
latexmk -c
```

## Editing the Template

Edit the front-matter values in `main.tex`:

```tex
\newcommand{\thesistitle}{[Dissertation Title]:\\ \mbox{[Optional Subtitle]}}
\newcommand{\authorname}{[Student Name]}
\newcommand{\authorid}{[Student Number]}
\newcommand{\authordegree}{M.Sc.}
\newcommand{\thesismonth}{June 2026}
```

Before submission, replace the bracketed placeholders with the final dissertation title, student name, and student number.

Write the main content in the files under `sections/`. The current chapter files contain formatting and writing guidance rather than personal dissertation content.

## Figures

Place figures in the `figures/` folder and include them using:

```tex
\begin{figure}[htbp]
\centering
\includegraphics[width=0.82\linewidth]{figures/examplefigure.pdf}
\caption{Example figure caption.}
\label{fig:example_figure}
\end{figure}
```

Replace `figures/examplefigure.pdf` with your own figure path when needed.

## References

Add BibTeX entries to `Bib.bib`, then cite them in the chapter files:

```tex
\cite{sample_article}
```

The bibliography is generated automatically when compiling with `latexmk`.

## Privacy Notes

This template intentionally uses placeholders for student name and student number. Do not commit personal signatures, private contact details, student IDs, or confidential data unless you are deliberately preparing a private submission copy.

Generated LaTeX files such as `main.aux`, `main.log`, `main.pdf`, and local editor settings are excluded by `.gitignore`.

