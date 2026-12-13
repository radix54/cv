\ProvidesClass{deedy-resume}[2026/12/13 Deedy-Resume Bilingual CV Class]
\NeedsTeXFormat{LaTeX2e}

\providecommand{\cvlang}{en}
\DeclareOption{en}{\renewcommand{\cvlang}{en}}
\DeclareOption{it}{\renewcommand{\cvlang}{it}}
\DeclareOption{print}{\def\@cv@print{}}
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{article}
}
\ProcessOptions\relax
\LoadClass{article}

% Page geometry (A4 single page)
\RequirePackage[a4paper, hmargin=1.25cm, vmargin=0.8cm]{geometry}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[english]{babel}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{titlesec}
\RequirePackage[absolute]{textpos}
\RequirePackage{enumitem}
\RequirePackage{microtype}

% Fonts: Lato (Light/Regular/Bold/Hairline) & Raleway (Medium/ExtraLight)
\RequirePackage[lining,tabular]{lato}
\RequirePackage[lining,medium]{raleway}

% Color definitions (Deedy-Resume palette)
\definecolor{date}{HTML}{666666}
\definecolor{primary}{HTML}{2B2B2B}
\definecolor{headings}{HTML}{6A6A6A}
\definecolor{subheadings}{HTML}{333333}

\color{primary}
\renewcommand{\familydefault}{\latofamily}
\pagestyle{empty}

% Helper font selectors matching Deedy-Resume OpenFonts weights
\newcommand{\deedyhairline}{\fontfamily{lato-TLF}\fontseries{ul}\selectfont}
\newcommand{\deedylight}{\fontfamily{lato-TLF}\fontseries{l}\selectfont}
\newcommand{\deedybold}{\fontfamily{lato-TLF}\fontseries{b}\selectfont}
\newcommand{\deedyraleway}{\fontfamily{Raleway-LF}\fontseries{medium}\selectfont}
\newcommand{\deedyralewaylight}{\fontfamily{Raleway-LF}\fontseries{extralight}\selectfont}

% Top-right Last Updated stamp
\setlength{\TPHorizModule}{1mm}
\setlength{\TPVertModule}{1mm}
\newcommand{\lastupdated}[1]{%
  \begin{textblock}{70}(128,4.5)%
    \raggedleft
    \color{date}\deedyralewaylight\fontsize{8pt}{10pt}\selectfont #1%
  \end{textblock}%
}

% Header name & contact block
\newcommand{\namesection}[3]{%
  \begin{center}%
    \vspace*{-0.5\baselineskip}%
    {\fontsize{36pt}{42pt}\deedyhairline #1 \deedylight #2}\\[5pt]
    {\color{headings}\deedyraleway\fontsize{9.5pt}{12.5pt}\selectfont #3}%
  \end{center}%
  \vspace{-8pt}%
  \noindent\makebox[\linewidth]{\color{headings}\rule{\paperwidth}{0.4pt}}%
  \vspace{-6pt}%
}

% Section & subsection formatting
\titlespacing{\section}{0pt}{5pt}{2pt}
\titlespacing{\subsection}{0pt}{2.5pt}{1.5pt}
\newcommand{\sectionsep}{\vspace{7pt}}

\titleformat{\section}{%
  \color{headings}\deedylight\fontsize{14pt}{18pt}\selectfont\raggedright\uppercase%
}{}{0em}{}

\titleformat{\subsection}{%
  \color{subheadings}\deedybold\fontsize{10.5pt}{12pt}\selectfont\raggedright\uppercase%
}{}{0em}{}

\newcommand{\runsubsection}[1]{%
  {\color{subheadings}\deedybold\fontsize{10.5pt}{12pt}\selectfont\uppercase{#1} }\normalfont%
}

\newcommand{\descript}[1]{%
  {\color{subheadings}\deedyraleway\fontsize{10pt}{12pt}\selectfont #1\\}\normalfont%
}

\newcommand{\location}[1]{%
  {\color{headings}\deedyraleway\fontsize{9pt}{11pt}\selectfont #1\\}\normalfont%
}

% Compact bullet list matching Deedy-Resume tightemize
\newenvironment{tightemize}{%
  \vspace{-7pt}%
  \begin{itemize}[leftmargin=1.1em, itemsep=2pt, topsep=2pt, parsep=0pt, partopsep=0pt]%
  \fontsize{9.5pt}{11.5pt}\selectfont%
}{%
  \end{itemize}%
}
