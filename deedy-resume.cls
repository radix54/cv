\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{deedy-resume}[2026/12/28 Single-column bilingual CV class]

\providecommand{\cvlang}{en}
\DeclareOption{en}{\renewcommand{\cvlang}{en}}
\DeclareOption{it}{\renewcommand{\cvlang}{it}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

\RequirePackage[a4paper, hmargin=1.6cm, top=1.4cm, bottom=1.1cm]{geometry}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[english]{babel}
\RequirePackage[lining,tabular]{lato}
\RequirePackage[lining,medium]{raleway}
\RequirePackage{xcolor}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{microtype}
\RequirePackage[hidelinks, pdflang=\cvlang]{hyperref}

% Text extraction: make copied or parsed text plain Unicode. The f-ligatures are
% disabled because they are extracted as one character (U+FB01), which breaks
% keyword searches for words such as "configured".
\input{glyphtounicode}
\pdfgentounicode=1
\DisableLigatures[f]{encoding=T1}

% Colours
\definecolor{primary}{HTML}{222222}
\definecolor{secondary}{HTML}{555555}
\definecolor{accent}{HTML}{0B6E75} % change this to recolour the whole CV
\colorlet{rule}{accent!45}

% Body: Lato, ragged right, never split a word across lines
\renewcommand{\familydefault}{\latofamily}
\newcommand{\cvbodysize}{\fontsize{9.8pt}{13.3pt}\selectfont}
\newcommand{\cvdisplay}{\fontfamily{Raleway-LF}\selectfont}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\AtBeginDocument{%
  \color{primary}\cvbodysize\raggedright
  \hyphenpenalty=10000 \exhyphenpenalty=10000
}

% \cvreadfile\macro{file}: store the single line of a file in a macro, so that
% contact details live only in info/contacts/.
\newread\cv@file
\newcommand{\cvreadfile}[2]{%
  \openin\cv@file=#2\relax
  \begingroup\endlinechar=-1 \global\read\cv@file to #1\endgroup
  \closein\cv@file
}

% \cvurl\macro: link to a URL, shown without scheme, "www." and final slash
\ExplSyntaxOn
\cs_new_protected:Npn \cvurl #1
  {
    \tl_set_eq:NN \l_tmpa_tl #1
    \regex_replace_once:nnN { \A https?://(www\.)? } { } \l_tmpa_tl
    \regex_replace_once:nnN { / \Z } { } \l_tmpa_tl
    \href{#1}{ \tl_use:N \l_tmpa_tl }
  }
\ExplSyntaxOff

% \cvmeta{title}{subject}{keywords}: PDF metadata
\newcommand{\cvmeta}[3]{%
  \hypersetup{pdfauthor={Lorenzo Radice}, pdftitle={#1}, pdfsubject={#2},
    pdfkeywords={#3}}%
}

% \cvheader{name}{headline}{contact lines}
\newcommand{\cvsep}{\enspace\textcolor{accent}{|}\enspace}
\newcommand{\cvheader}[3]{%
  \begin{center}
    {\cvdisplay\bfseries\fontsize{25pt}{28pt}\selectfont\color{accent}#1\par}
    \vspace{3pt}
    {\fontsize{11.5pt}{14pt}\selectfont\color{secondary}#2\par}
    \vspace{4pt}
    {\fontsize{9.5pt}{12.8pt}\selectfont #3\par}
  \end{center}
  \vspace{-7pt}
}

% Section headings
\titleformat{\section}
  {\cvdisplay\bfseries\fontsize{11.5pt}{14pt}\selectfont\color{accent}}
  {}{0pt}{}[{\vspace{1.5pt}\color{rule}\titlerule[0.5pt]}]
\titlespacing*{\section}{0pt}{12.5pt}{5.5pt}

% \cventry{role or degree}{organisation, place}{dates}
\newcommand{\cventry}[3]{%
  \par\textbf{#1}\cvsep #2\hfill{\color{secondary}\mbox{#3}}\par
}
\newcommand{\cventrysep}{\par\vspace{7pt}}

% \cvrepo[shown text]{url without https://}: repository link, used in place of
% the dates of \cventry
\newcommand{\cvrepo}[2][]{%
  \href{https://#2}{\fontsize{9.2pt}{13.3pt}\selectfont
    \if\relax\detokenize{#1}\relax #2\else #1\fi}%
}

% \cvline{label}{content}
\newcommand{\cvline}[2]{\par\textbf{#1:} #2\par}

\newlist{cvbullets}{itemize}{1}
\setlist[cvbullets]{label=\textcolor{accent}{\textbullet}, leftmargin=1.15em, itemsep=1.8pt,
  topsep=1.5pt, parsep=0pt, partopsep=0pt}
