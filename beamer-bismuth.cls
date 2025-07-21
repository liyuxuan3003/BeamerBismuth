\ProvidesClass{beamer-bismuth}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% -------------------------------- %
% Load document class <ctexbeamer>
% compress          -> Use small navigation bar
% aspectratio=169   -> Use 16:9 frame
% noamsthm			-> Disable beamer theorem
\LoadClass[compress,aspectratio=169,noamsthm]{ctexbeamer}

% -------------------------------- %
% Font Setting
\setCJKmainfont[AutoFakeSlant]{Noto Serif CJK SC}
\setCJKsansfont[AutoFakeSlant]{Noto Sans CJK SC}
\setCJKmonofont[AutoFakeBold,AutoFakeSlant]{FandolFang}

% -------------------------------- %
% Load Package <hyperref> : Hyperlinks for ref/cite/toc
% hidelinks -> Hide box of hyperlinks
\PassOptionsToPackage{hidelinks}{hyperref}
\RequirePackage{hyperref}

% Show number of chapter and section in PDF Outline
\hypersetup{bookmarksnumbered=true}

% Set title and author of PDF
\hypersetup{pdftitle=\@title}
\hypersetup{pdfauthor=\@author}

% -------------------------------- %
% Load Package <footmisc> : Set footnote format
% multiple -> Change continuous footnote mark from "12" to "1,2"
\PassOptionsToPackage{multiple}{footmisc}
\RequirePackage{footmisc}
% Disable indent of footnote
\setlength{\footnotemargin}{0.0pt}

% -------------------------------- %
% Add spaces between pargraphs
\setlength{\parskip}{6.0pt}

% -------------------------------- %
% Set beamer theme Luebeck
\usetheme{Luebeck}
% Set beamer outertheme miniframes -> little dots on the top
\useoutertheme{miniframes}
% Set beemer colortheme seahorse   -> light blue
\usecolortheme{seahorse}
% Use serif for math and title
\usefonttheme[stillsansseriftext]{serif}
% Use number for caption
\setbeamertemplate{caption}[numbered]

% Add frame number to navigation symbols 
\addtobeamertemplate{navigation symbols}{}%
{%
    \usebeamerfont{footline}%
    \usebeamercolor[fg]{normal text}%
    \hspace{5pt}%
    \raisebox{1.5pt}{\insertframenumber/\inserttotalframenumber}%
}%

% Define section pag%e
\AtBeginSection[]
{%
    \begin{frame}%
        \vfill%
        \centering%
        ~%
        \begin{beamercolorbox}[sep=15pt,center]{title}%
            \usebeamerfont{title}%
            \insertsectionnumber\quad\insertsectionhead\par%
        \end{beamercolorbox}%
        ~%
        \vfill%
    \end{frame}%
}%

% Define subsection page
\AtBeginSubsection[]%
{%
    \begin{frame}%
        \vfill%
        \centering%
        ~%
        \begin{beamercolorbox}[sep=10pt,wd=0.5\linewidth,center]{title}%
            \usebeamerfont{subtitle}%
            \insertsectionnumber.\insertsubsectionnumber\quad\insertsubsectionhead\par%
        \end{beamercolorbox}%
        ~%
        \vfill%
    \end{frame}%
}%