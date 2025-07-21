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
\setlength{\parskip}{6pt}

\usetheme{Luebeck}
\useoutertheme{miniframes}

\usecolortheme{seahorse}
\usecolortheme{orchid}

\usefonttheme[stillsansseriftext]{serif}

\setbeamertemplate{footline}[frame number]

\setbeamertemplate{caption}[numbered]

\AtBeginSection[]
{
	\begin{frame}
        \tableofcontents[currentsection,hideallsubsections]
	\end{frame}
}
