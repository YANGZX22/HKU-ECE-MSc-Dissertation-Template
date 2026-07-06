<h1 align="center">HKU ECE M.Sc. 畢業論文 LaTeX 模板</h1>

<p align="center">
<a href="README.md">English</a> | <a href="README.zh-CN.md">简体中文</a> | 繁體中文
</p>

本倉庫提供一個香港大學工程學院 ECE Master of Science (M.Sc.) 畢業論文 (Dissertation) 的 LaTeX 模板。模板已配置好首頁、前置頁、章節結構、目錄、圖表目錄、參考文獻、樣例圖片和章節寫作說明，可以直接作為論文項目的起點。

## 預覽

樣例編譯 PDF 的第一頁：

<p align="center">
  <img src="assets/preview-page-1.png" alt="模板首頁預覽" width="320">
</p>

## 格式

- 遵循 2026 HKU ECE M.Sc. Moodle 提供的 [.docx 模板](https://docs.google.com/document/d/1-CYaa02tVP_KbrOG3NTDs8q2SehJ-lYF/edit?usp=sharing&ouid=107516997935154803843&rtpof=true&sd=true)
- A4 頁面，12 pt Times 風格正文字體
- 雙倍行距和匹配論文格式的頁邊距
- 首頁、摘要、聲明、致謝、目錄、表目錄、圖目錄
- `CHAPTER N  TITLE` 形式的章節標題
- 公式、圖、表按章節編號
- 使用 `IEEEtran.bst` 生成 IEEE 風格參考文獻
- `sections/` 中提供章節寫作骨架
- 第 5 章包含樣例圖片引用
- 包含樣例編譯 PDF：`main.pdf`

## 項目結構

```text
.
├── main.tex                  # LaTeX 主文件
├── Bib.bib                   # 示例 BibTeX 文獻庫
├── assets/
│   └── preview-page-1.png    # README 中使用的首頁預覽圖
├── sections/                 # 各章節文件
│   ├── section_1.tex
│   ├── section_2.tex
│   ├── section_3.tex
│   ├── section_4.tex
│   ├── section_5.tex
│   └── section_6.tex
├── figures/
│   └── examplefigure.pdf     # section_5.tex 中使用的樣例圖片
├── main.pdf                  # 樣例編譯 PDF
├── texcount.pl               # 本地字數統計輔助腳本
├── .latexmkrc                # latexmk 配置
└── README.md
```

## 快速開始

安裝 TeX Live 或 MacTeX 後，在模板目錄運行：

```bash
latexmk -pdf main.tex
```

編譯結果會生成 `main.pdf`。本倉庫已包含一個樣例編譯版 `main.pdf`，方便在自行編譯前預覽模板效果。

清理編譯中間文件可運行：

```bash
latexmk -c
```

## 修改首頁資訊

在 `main.tex` 中修改前置資訊：

```tex
\newcommand{\thesistitle}{[Dissertation Title]:\\ \mbox{[Optional Subtitle]}}
\newcommand{\authorname}{[Student Name]}
\newcommand{\authorid}{[Student Number]}
\newcommand{\authordegree}{B. Eng. (HKU)}
\newcommand{\thesismonth}{June 2026}
```

提交前，將方括號中的佔位符替換為最終論文題目、姓名和學號。

`\authordegree` 應填寫你的第一學位和大學簡稱，即 “Put down your 1st degree, with the abbreviation of the name of your university”，例如 `B. Eng. (HKU)`。

正文內容寫在 `sections/` 目錄下的章節文件中。目前這些文件保留的是格式說明和寫作提示，不包含個人論文正文。

## 圖片

> [!NOTE]
> `assets/` 和 `figures/` 用途不同。`assets/` 只用於 README/GitHub 頁面預覽，
> 不參與論文 LaTeX 編譯；論文正文中真正使用的圖片應放在 `figures/` 目錄，
> 並在 `.tex` 文件中引用。

將圖片放入 `figures/` 目錄，並按以下方式引用：

```tex
\begin{figure}[htbp]
\centering
\includegraphics[width=0.82\linewidth]{figures/examplefigure.pdf}
\caption{Example figure caption.}
\label{fig:example_figure}
\end{figure}
```

需要使用自己的圖片時，把 `figures/examplefigure.pdf` 替換成實際圖片路徑即可。

## 參考文獻

將 BibTeX 條目加入 `Bib.bib`，然後在章節中引用：

```tex
\cite{sample_article}
```

使用 `latexmk` 編譯時，參考文獻會自動生成。

## 私隱說明

模板將姓名和學號設置為佔位符。除非是在準備私人提交版本，否則不要把個人簽名、私人聯絡方式、真實學號或保密資料提交到公開倉庫。

## 授權條款

本項目基於 [MIT License](LICENSE) 發布。
