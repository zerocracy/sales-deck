% SPDX-FileCopyrightText: Copyright (c) 2024-2025 Zerocracy
% SPDX-License-Identifier: MIT

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pitch}[Package for Pitches]
\LoadClass{article}

\RequirePackage{fontspec}
  \setmainfont{PT Serif}
  \setsansfont{PT Sans}
  \setmonofont{PT Mono}
\RequirePackage{microtype}
\RequirePackage{tikz}
  \usetikzlibrary{arrows}
  \usetikzlibrary{arrows.meta}
\RequirePackage[export]{adjustbox}
\RequirePackage{anyfontsize}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{csquotes}
\RequirePackage{textcomp}
\RequirePackage{svg}
\RequirePackage{multicol}
\RequirePackage{setspace}
\RequirePackage[paperwidth=11in, paperheight=5in]{geometry}
\RequirePackage{hyperref}
  \hypersetup{colorlinks=true,allcolors=blue,
    pdflang={en},pdfdisplaydoctitle=true}
\RequirePackage{xcolor}
  \input{palette.tex}
\RequirePackage{graphicx}
\pagestyle{empty}

\renewcommand\emph[1]{\textcolor{red}{#1}}

% Each deck exports its own copy of the logo during parallel builds.
\newcommand\pitchLogo[1]{%
  \includesvg[width=#1,inkscapename=\jobname-logo]{logo.svg}}

\newcommand\slide[1]{%
  \pagebreak\topskip0pt\vspace*{\fill}%
  \begin{center}\LARGE%
  #1
  \end{center}%
  \vspace*{\fill}}

\color{black}
\pagecolor{steel}
\renewcommand{\familydefault}{\sfdefault}

\newcommand\pitchFinal{
  \slide{
  \href{https://www.zerocracy.com}{zerocracy.com}
  \par
  \vspace*{1em}
  {\large
  \href{https://t.me/zerocracy}{Telegram}
  \(\cdot\)
  \href{https://www.linkedin.com/company/zerocracy/}{LinkedIn}
  \(\cdot\)
  \href{https://www.github.com/zerocracy/}{GitHub}
  \(\cdot\)
  \href{https://www.youtube.com/playlist?list=PLaIsQH4uc08yC4-991xt-SGSisteMtD_w}{YouTube}
  \(\cdot\)
  \href{https://instagram.com/zerocracy}{Instagram}
  \par}
  \vspace*{1em}
  {\large\href{mailto:team@zerocracy.com}{team@zerocracy.com}\par}}}

\endinput
