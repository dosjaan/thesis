\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{Thesis}[2025/10/28 v1.0 NUM Thesis Class]
\LoadClass[a4paper,12pt]{report}
\ProcessOptions

% ========================
%  Unicode / Fonts (XeLaTeX)
% ========================
\RequirePackage{fontspec}
\defaultfontfeatures{Scale=MatchLowercase}
\newcommand{\thesismainfont}{DejaVu Serif}
\IfFontExistsTF{Times New Roman}{
  \renewcommand{\thesismainfont}{Times New Roman}
}{
  \IfFontExistsTF{Noto Serif}{\renewcommand{\thesismainfont}{Noto Serif}}{}
}
\setmainfont{\thesismainfont}
\newfontfamily\cyrillicfont{\thesismainfont}
\newfontfamily\mongolianfont{\thesismainfont}
\usepackage{pgfplots}
\RequirePackage{polyglossia}
\setdefaultlanguage{mongolian}
\setotherlanguage{english}
\RequirePackage{acronym}

% ========================
%  Common Packages
% ========================
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{graphicx}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{listings}
\RequirePackage[labelsep=quad,indention=10pt]{caption}
\RequirePackage{subcaption}
\RequirePackage[para]{threeparttable}
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
\RequirePackage{float}
\RequirePackage{amsmath,amsfonts,amssymb,amsthm,xspace}
\RequirePackage{siunitx}
\RequirePackage{mathrsfs}
\RequirePackage{titlepic}
\RequirePackage[square,numbers,sort&compress]{natbib}
\RequirePackage{longtable}
\RequirePackage[titles]{tocloft}
\RequirePackage{lscape}
\RequirePackage{adjustbox}
\RequirePackage{rotating}
\RequirePackage{hyperref}
\usepackage{tikz}
\usetikzlibrary{arrows.meta,calc}
\usepackage{amsmath}
\usepackage{tikz}
\usetikzlibrary{positioning}
\usetikzlibrary{arrows.meta}
\usetikzlibrary{shapes.misc}

\hypersetup{
  pdfpagemode={UseOutlines},
  bookmarks=true,
  bookmarksopen=true,
  colorlinks=true,
  linkcolor=black,
  citecolor=black,
  urlcolor=black,
  unicode=true,
  pdfstartview={FitV},
  breaklinks=true
}

% ========================
%  Page Layout
% ========================
\RequirePackage{geometry}
\geometry{
  left=30mm,
  top=25mm,
  right=20mm,
  bottom=20mm,
  headheight=15pt
}
\setstretch{1.5}
\setlength{\parindent}{15pt}
\setlength{\parskip}{2.0ex plus0.5ex minus0.2ex}

% ========================
%  Title / Section formats
% ========================
\titlespacing{\chapter}{0pt}{-70pt}{1pt}
\titleformat{\chapter}[block]{\huge\bfseries\centering}{\textsc{Бүлэг \thechapter.}}{0.5em}{}
\titlespacing{\section}{0pt}{0pt}{1pt}
\titleformat{\section}[block]{\Large\bfseries}{\thesection.}{0.5em}{}
\titlespacing{\subsection}{0pt}{0pt}{1pt}
\titleformat{\subsection}[block]{\large\bfseries}{\thesubsection}{0.1em}{}

% ========================
%  TOC / Figures / Tables
% ========================
\renewcommand\contentsname{Гарчиг}
\newcommand\listfigname{Зураг болон хүснэгтийн жагсаалт}
\newcommand\listsymbolname{Товчилсон үгсийн жагсаалт}

\renewcommand{\cftdotsep}{2}
\renewcommand{\cftfigpresnum}{Зураг \ }
\renewcommand{\cfttabpresnum}{Хүснэгт \ }
\addto\captionsmongolian{
  \renewcommand{\listfigurename}{Зургийн жагсаалт}
}

% ========================
%  Header / Footer
% ========================
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{2pt}
\fancyhead[C]{\textsc{\leftmark}}
\fancyfoot[C]{\thepage}

% ========================
%  Useful macros
% ========================
\newcommand{\fref}[1]{Зураг~\ref{#1}}
\newcommand{\tref}[1]{Хүснэгт~\ref{#1}}
\newcommand\addtotoc[1]{\addcontentsline{toc}{chapter}{#1}}
% Кирилл текстийн зураас таслалт
\XeTeXlinebreaklocale "mn"
\XeTeXlinebreakskip = 0pt plus 1pt

% Captions кирилл хэлээр
\addto\captionsmongolian{
  \renewcommand{\listfigurename}{Зургийн жагсаалт}
  \renewcommand{\listtablename}{Хүснэгтийн жагсаалт}
  \renewcommand{\figurename}{Зураг}
  \renewcommand{\tablename}{Хүснэгт}
}
% End of Thesis class
