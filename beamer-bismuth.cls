\ProvidesClass{beamer-bismuth}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% -------------------------------- %
% Load package <kvoptions> : Process key value options
\RequirePackage{kvoptions}
% Define kvoptions prefix
\SetupKeyvalOptions{family=bismuth,prefix=bismuth@}
% Define key
\DeclareStringOption[zh-cn]{language}
\DeclareBoolOption[false]{indent}
% Process key
\ProcessKeyvalOptions{bismuth}

% -------------------------------- %
% Load document class <ctexbeamer>
% compress          -> Use small navigation bar
% aspectratio=169   -> Use 16:9 frame
% noamsthm			-> Disable beamer theorem
\ifdefstring{\bismuth@language}{zh-cn}%
{%
    \LoadClass[compress,aspectratio=169,noamsthm]{ctexbeamer}%
}%

% Load document class <beamer>
% compress          -> Use small navigation bar
% aspectratio=169   -> Use 16:9 frame
% noamsthm			-> Disable beamer theorem
\ifdefstring{\bismuth@language}{en-us}%
{%
    \LoadClass[compress,aspectratio=169,noamsthm]{beamer}%
}%

% -------------------------------- %
% Font Setting
% For language=zh-cn
\ifdefstring{\bismuth@language}{zh-cn}%
{%
    \setCJKmainfont[AutoFakeSlant]{Noto Serif CJK SC}%
    \setCJKsansfont[AutoFakeSlant]{Noto Sans CJK SC}%
    \setCJKmonofont[AutoFakeBold,AutoFakeSlant]{FandolFang}%
}{}%

% -------------------------------- %
% Load Package <hyperref> : Hyperlinks for ref/cite/toc
% hidelinks -> Hide box of hyperlinks
\PassOptionsToPackage{hidelinks}{hyperref}
\RequirePackage{hyperref}

% -------------------------------- %
% Load Package <footmisc> : Set footnote format
% multiple -> Change continuous footnote mark from "12" to "1,2"
\PassOptionsToPackage{multiple}{footmisc}
\RequirePackage{footmisc}
% Disable indent of footnote
\ifbool{bismuth@indent}{}{\setlength{\footnotemargin}{0.0pt}}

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