<h1 align="center">HKU ECE M.Sc. 毕业论文 LaTeX 模板</h1>

<p align="center">
<a href="README.md">English</a> | 简体中文 | <a href="README.zh-HK.md">繁體中文</a>
</p>

本仓库提供一个香港大学工程学院 ECE Master of Science (M.Sc.) 毕业论文 (Dissertation) 的 LaTeX 模板。模板已经配置好首页、前置页、章节结构、目录、图表目录、参考文献、样例图片和章节写作说明，可以直接作为论文项目的起点。

## 预览

样例编译 PDF 的第一页：

<p align="center">
  <img src="assets/preview-page-1.png" alt="模板首页预览" width="320">
</p>

## 格式

- 遵循 2026 HKU ECE M.Sc. Moodle 提供的 [.docx 模板](https://docs.google.com/document/d/1-CYaa02tVP_KbrOG3NTDs8q2SehJ-lYF/edit?usp=sharing&ouid=107516997935154803843&rtpof=true&sd=true)
- A4 页面，12 pt Times 风格正文字体
- 双倍行距和匹配论文格式的页边距
- 首页、摘要、声明、致谢、目录、表目录、图目录
- `CHAPTER N  TITLE` 形式的章节标题
- 公式、图、表按章节编号
- 使用 `IEEEtran.bst` 生成 IEEE 风格参考文献
- `sections/` 中提供章节写作骨架
- 第 5 章包含样例图片引用
- 包含样例编译 PDF：`main.pdf`

## 项目结构

```text
.
├── main.tex                  # LaTeX 主文件
├── Bib.bib                   # 示例 BibTeX 文献库
├── assets/
│   └── preview-page-1.png    # README 中使用的首页预览图
├── sections/                 # 各章节文件
│   ├── section_1.tex
│   ├── section_2.tex
│   ├── section_3.tex
│   ├── section_4.tex
│   ├── section_5.tex
│   └── section_6.tex
├── figures/
│   └── examplefigure.pdf     # section_5.tex 中使用的样例图片
├── main.pdf                  # 样例编译 PDF
├── texcount.pl               # 本地字数统计辅助脚本
├── .latexmkrc                # latexmk 配置
└── README.md
```

## 快速开始

安装 TeX Live 或 MacTeX 后，在模板目录运行：

```bash
latexmk -pdf main.tex
```

编译结果会生成 `main.pdf`。本仓库已包含一个样例编译版 `main.pdf`，方便在自行编译前预览模板效果。

清理编译中间文件可运行：

```bash
latexmk -c
```

## 修改首页信息

在 `main.tex` 中修改前置信息：

```tex
\newcommand{\thesistitle}{[Dissertation Title]:\\ \mbox{[Optional Subtitle]}}
\newcommand{\authorname}{[Student Name]}
\newcommand{\authorid}{[Student Number]}
\newcommand{\authordegree}{B. Eng. (HKU)}
\newcommand{\thesismonth}{June 2026}
```

提交前，将方括号中的占位符替换为最终论文题目、姓名和学号。

`\authordegree` 应填写你的第一学位和大学简称，即 “Put down your 1st degree, with the abbreviation of the name of your university”，例如 `B. Eng. (HKU)`。

正文内容写在 `sections/` 目录下的章节文件中。目前这些文件保留的是格式说明和写作提示，不包含个人论文正文。

## 图片

> [!NOTE]
> `assets/` 和 `figures/` 用途不同。`assets/` 只用于 README/GitHub 页面预览，不参与论文 LaTeX 编译；论文正文中真正使用的图片应放在 `figures/` 目录，并在 `.tex` 文件中引用。

将图片放入 `figures/` 目录，并按以下方式引用：

```tex
\begin{figure}[htbp]
\centering
\includegraphics[width=0.82\linewidth]{figures/examplefigure.pdf}
\caption{Example figure caption.}
\label{fig:example_figure}
\end{figure}
```

需要使用自己的图片时，把 `figures/examplefigure.pdf` 替换成实际图片路径即可。

## 参考文献

将 BibTeX 条目加入 `Bib.bib`，然后在章节中引用：

```tex
\cite{sample_article}
```

使用 `latexmk` 编译时，参考文献会自动生成。

## 隐私说明

模板将姓名和学号设置为占位符。除非是在准备私人提交版本，否则不要把个人签名、私人联系方式、真实学号或保密数据提交到公开仓库。

## 许可证

本项目基于 [MIT License](LICENSE) 发布。
