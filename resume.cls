%-------------------------
% resume.cls -- layout and styling for the resume (no personal content here)
% Authors : Sourabh Bajaj, Jake Gutierrez, Bruno Jucá
% Based off of: https://github.com/sb2nov/resume, https://github.com/jakegut/resume
% License : MIT
%
% Class options:
%   english (default) | brazilian   -> babel language, PDF language tag
%   letterpaper (default) | a4paper -> page size
%-------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2026/12/15 Resume class]

%----------OPTIONS----------
\newcommand{\resume@babel}{english}
\newcommand{\resume@pdflang}{en-US}
\DeclareOption{english}{\renewcommand{\resume@babel}{english}\renewcommand{\resume@pdflang}{en-US}}
\DeclareOption{brazilian}{\renewcommand{\resume@babel}{brazilian}\renewcommand{\resume@pdflang}{pt-BR}}
\DeclareOption{portuguese}{\renewcommand{\resume@babel}{brazilian}\renewcommand{\resume@pdflang}{pt-BR}}
\newcommand{\resume@paper}{letterpaper}
\DeclareOption{letterpaper}{\renewcommand{\resume@paper}{letterpaper}}
\DeclareOption{a4paper}{\renewcommand{\resume@paper}{a4paper}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[\resume@paper,11pt]{article}

%----------PACKAGES----------
% cmap must come before fontenc
\RequirePackage{cmap}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[margin=.5in,footskip=12pt,heightrounded]{geometry}
\RequirePackage{titlesec}
\RequirePackage[usenames,dvipsnames]{color}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage[\resume@babel]{babel}
\RequirePackage{tabularx}
\RequirePackage[normalem]{ulem}
\RequirePackage[hidelinks,unicode,pdflang=\resume@pdflang]{hyperref}
\renewcommand{\ULdepth}{3.3pt}

%----------ATS / MACHINE READABILITY----------
% Map every glyph to real Unicode so copied/extracted text is clean.
\input{glyphtounicode}
% Ligatures render as one glyph but extract as plain letters
% ("Scientific", not "Scienti<U+FB01>c"), which keyword matchers need.
\pdfglyphtounicode{fi}{0066 0069}
\pdfglyphtounicode{fl}{0066 006C}
\pdfglyphtounicode{ff}{0066 0066}
\pdfglyphtounicode{ffi}{0066 0066 0069}
\pdfglyphtounicode{ffl}{0066 0066 006C}
% Open Sans names its ligature glyphs by code point
\pdfglyphtounicode{uniFB00}{0066 0066}
\pdfglyphtounicode{uniFB01}{0066 0069}
\pdfglyphtounicode{uniFB02}{0066 006C}
\pdfglyphtounicode{uniFB03}{0066 0066 0069}
\pdfglyphtounicode{uniFB04}{0066 0066 006C}
\pdfgentounicode=1

%----------FONT----------
% \RequirePackage{lmodern}
\RequirePackage[default]{opensans}
\renewcommand{\seriesdefault}{l}
\renewcommand{\bfdefault}{m}

%----------PAGE STYLE----------
\pagestyle{fancy}
\fancyhf{}
\fancyfoot{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

\urlstyle{same}
\raggedbottom
\raggedright
\setlength{\tabcolsep}{0in}

% Sections formatting
\titleformat{\section}{
  \vspace{-5pt}\raggedright\large
}{}{0em}{}[\color{black}\titlerule \vspace{-3pt}]

%----------INPUT WITH EXAMPLE FALLBACK----------
% \resumeinput{content/en} loads content/en.tex if it exists,
% otherwise content/en.example.tex (placeholder data shipped with the repo).
% Define \resumeexamples before the class loads (make examples does) to force the examples.
\newcommand{\resumeinput}[1]{%
  \ifdefined\resumeexamples\input{#1.example.tex}\else
  \IfFileExists{#1.tex}{\input{#1.tex}}{%
    \ClassWarningNoLine{resume}{#1.tex not found, using #1.example.tex (run `make init')}%
    \input{#1.example.tex}}\fi}

%----------PERSONAL INFO (set these in personal.tex)----------
\newcommand{\resume@name}{}
\newcommand{\resume@phone}{}
\newcommand{\resume@email}{}
\newcommand{\resume@linkedin}{}
\newcommand{\resume@github}{}
\newcommand{\resume@website}{}
\def\name#1{\renewcommand{\resume@name}{#1}}
\newcommand{\phone}[1]{\renewcommand{\resume@phone}{#1}}
\def\email#1{\renewcommand{\resume@email}{#1}}
\newcommand{\linkedin}[1]{\renewcommand{\resume@linkedin}{#1}} % handle only, e.g. bruno-juca
\newcommand{\github}[1]{\renewcommand{\resume@github}{#1}}     % handle only, e.g. brunojuca
\newcommand{\website}[1]{\renewcommand{\resume@website}{#1}}   % without https://

% Document title used in PDF metadata, e.g. \resumetitle{Resume} / {Currículo}
\newcommand{\resume@title}{Resume}
\newcommand{\resumetitle}[1]{\renewcommand{\resume@title}{#1}}

% Separator between contact items
\newcommand{\resume@sep}{ $|$ }
\newcommand{\resume@contact}[2]{%
  \ifx\resume@first\relax\else\resume@sep\fi
  \let\resume@first\@undefined
  \href{#1}{\uline{#2}}}

% Header: name + contact line (all plain, selectable text; no icons)
\newcommand{\makeheader}{%
  \hypersetup{
    pdftitle={\resume@name\space -- \resume@title},
    pdfauthor={\resume@name},
  }%
  \edef\resume@tel{\expandafter\zap@space\resume@phone{} \@empty}%
  \begin{center}
    \textbf{\Huge\resume@name} \\ \vspace{5pt}
    \small
    \let\resume@first\relax
    \ifx\resume@phone\@empty\else\resume@contact{tel:\resume@tel}{\resume@phone}\fi
    \ifx\resume@email\@empty\else\resume@contact{mailto:\resume@email}{\resume@email}\fi
    \ifx\resume@linkedin\@empty\else\resume@contact{https://linkedin.com/in/\resume@linkedin}{linkedin.com/in/\resume@linkedin}\fi
    \ifx\resume@github\@empty\else\resume@contact{https://github.com/\resume@github}{github.com/\resume@github}\fi
    \ifx\resume@website\@empty\else\resume@contact{https://\resume@website}{\resume@website}\fi
  \end{center}
}

% Optional summary paragraph under the header
\newcommand{\summary}[1]{%
  \vspace{-6pt}
  {\small #1\par}
}

%----------ENTRY COMMANDS----------
\newcommand{\resumeItem}[1]{
  \item\small{
    {#1 \vspace{-2pt}}
  }
}

% {title}{right-top}{subtitle}{right-bottom}
\newcommand{\resumeSubheading}[4]{
  \vspace{-2pt}\item
    \begin{tabular*}{0.97\textwidth}[t]{l@{\extracolsep{\fill}}r}
      \textbf{#1} & #2 \\
      \textit{\small#3} & \textit{\small #4} \\
    \end{tabular*}\vspace{-7pt}
}

\newcommand{\resumeSubSubheading}[2]{
    \item
    \begin{tabular*}{0.97\textwidth}{l@{\extracolsep{\fill}}r}
      \textit{\small#1} & \textit{\small #2} \\
    \end{tabular*}\vspace{-7pt}
}

\newcommand{\resumeProjectHeading}[2]{
    \item
    \begin{tabular*}{0.97\textwidth}{l@{\extracolsep{\fill}}r}
      \small#1 & #2 \\
    \end{tabular*}\vspace{-7pt}
}

\newcommand{\resumeSubItem}[1]{\resumeItem{#1}\vspace{-4pt}}

\renewcommand\labelitemii{\textbullet}

\newcommand{\resumeSubHeadingListStart}{\begin{itemize}[leftmargin=0.15in, label={}]}
\newcommand{\resumeSubHeadingListEnd}{\end{itemize}}
\newcommand{\resumeItemListStart}{\begin{itemize}[leftmargin=0.2in, label=\textbullet]}
\newcommand{\resumeItemListEnd}{\end{itemize}}

% Skills block: \begin{skills} \skillgroup{Title}{a, b, c} ... \end{skills}
\newenvironment{skills}{%
  \begin{itemize}[leftmargin=0.15in, label={}]\small\item
  \let\resume@skillsep\relax
}{%
  \end{itemize}%
}
\newcommand{\skillgroup}[2]{%
  \resume@skillsep\textbf{#1}{: #2}\def\resume@skillsep{\\}%
}

\endinput
