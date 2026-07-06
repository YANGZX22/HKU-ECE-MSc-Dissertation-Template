<h1 align="center">HKU ECE M.Sc. Programme Dissertation LaTeX Template</h1>

<p align="center">
English | <a href="README.zh-CN.md">简体中文</a> | <a href="README.zh-HK.md">繁體中文</a>
</p>

This repository provides a LaTeX template for an HKU ECE Master of Science (M.Sc.) programme final dissertation/report. It is arranged as a clean starter project: the title page, front matter, chapter structure, table/list formatting, example references, and example figure are already wired together.

## Preview

First page of the compiled sample PDF:

<p align="center">
  <img src="assets/preview-page-1.png" alt="Template first page preview" width="320">
</p>

## Format

- Follow the [.docx template](https://docs.google.com/document/d/1-CYaa02tVP_KbrOG3NTDs8q2SehJ-lYF/edit?usp=sharing&ouid=107516997935154803843&rtpof=true&sd=true) provided by the HKU ECE M.Sc. programme Moodle
- A4 dissertation layout with 12 pt Times-style text
- Double line spacing and matched page margins
- Title page, abstract, declaration, acknowledgement, table of contents, list of tables, and list of figures
- Chapter headings in the form `CHAPTER N  TITLE`
- Per-chapter numbering for equations, figures, and tables
- IEEE-style bibliography via `IEEEtran.bst`
- Example chapter skeletons under `sections/`
- Example figure usage in Chapter 5
- Sample compiled PDF included as `main.pdf`

## Project Structure

```text
.
├── main.tex                  # Main LaTeX entry point
├── Bib.bib                   # Example BibTeX database
├── assets/
│   └── preview-page-1.png    # First-page preview used by README files
├── sections/                 # Chapter files
│   ├── section_1.tex
│   ├── section_2.tex
│   ├── section_3.tex
│   ├── section_4.tex
│   ├── section_5.tex
│   └── section_6.tex
├── figures/
│   └── examplefigure.pdf     # Sample figure used by section_5.tex
├── main.pdf                  # Sample compiled PDF
├── texcount.pl               # Local word-count helper
├── .latexmkrc                # latexmk helper configuration
└── README.md
```

## Quick Start

Install a LaTeX distribution such as TeX Live or MacTeX, then run:

```bash
latexmk -pdf main.tex
```

The output PDF will be generated as `main.pdf`. This repository includes a sample compiled `main.pdf` so you can preview the template output before compiling it yourself.

To clean generated files:

```bash
latexmk -c
```

## Overleaf

This template also works on Overleaf.

1. Download this repository as a ZIP file, or clone it locally and compress the project folder.
2. In Overleaf, create a new project with **New Project > Upload Project** and upload the ZIP file.
3. Open **Menu** and set **Main document** to `main.tex`.
4. Use the default `pdfLaTeX` compiler. The template is designed to compile with standard LaTeX packages available on Overleaf.
5. Keep the folder structure unchanged, especially `sections/`, `figures/`, `Bib.bib`, and `main.tex`.

If references or the table of contents look incomplete after the first compile, click **Recompile** again. Overleaf may need multiple passes to resolve citations, cross-references, and lists of figures/tables.

## Editing the Template

Edit the front-matter values in `main.tex`:

```tex
\newcommand{\thesistitle}{[Dissertation Title]:\\ \mbox{[Optional Subtitle]}}
\newcommand{\authorname}{[Student Name]}
\newcommand{\authorid}{[Student Number]}
\newcommand{\authordegree}{B. Eng. (HKU)}
\newcommand{\thesismonth}{June 2026}
```

Before submission, replace the bracketed placeholders with the final dissertation title, student name, and student number.

For `\authordegree`, put down your 1st degree, with the abbreviation of the name of your university, for example `B. Eng. (HKU)`.

Write the main content in the files under `sections/`. The current chapter files contain formatting and writing guidance rather than personal dissertation content.

## Figures

> [!NOTE]
> `assets/` and `figures/` have different purposes. `assets/` is only used for
> README/GitHub preview images and is not used when compiling the dissertation.
> Figures used in the dissertation body should be placed in `figures/` and
> referenced from `.tex` files.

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

## License

This project is released under the [MIT License](LICENSE).
