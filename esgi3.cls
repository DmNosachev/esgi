% esgi3.cls

\NeedsTeXFormat{LaTeX2e}
\ProvidesExplClass{esgi3}{2026-11-10}{1.0}{ESGI Journal Class}

\RequirePackage{iftex}
\RequireLuaTeX

%*******************
% параметры
%*******************

\tl_new:N \g_esgi_prnorddate_tl  % подписано в печать
\tl_new:N \g_esgi_prnordernum_tl % номер заказа
\tl_new:N \g_esgi_year_tl        % год
\tl_new:N \g_esgi_vol_tl         % том
\tl_new:N \g_esgi_num_tl         % номер
\fp_new:N \g_esgi_upl_tl         % усл. печ. листов
\fp_new:N \g_esgi_uil_tl         % уч. изд. листов
\bool_new:N \g_esgi_color_bool     % цвет true/false

% Обработка параметров класса
\DeclareKeys
{
    prnorddate .tl_set:N = \g_esgi_prnorddate_tl,
    prnorddate .initial:n  = 01.01.2026,

    prnordernum .tl_set:N = \g_esgi_prnordernum_tl,
    prnordernum .initial:n  = 13,

    year .tl_set:N = \g_esgi_year_tl,
    year .initial:n  = 2026,

    vol .tl_set:N = \g_esgi_vol_tl,
    vol .initial:n  = 13,

    num .tl_set:N = \g_esgi_num_tl,
    num .initial:n  = 4,

    upl .fp_set:N = \g_esgi_upl_tl,
    upl .initial:n  = 23.3,

    uil .fp_set:N = \g_esgi_uil_tl,
    uil .initial:n  = 13.3,

    color .bool_set:N = \g_esgi_color_bool,
    color .initial:v  = false,

    % неизвестные параметры передаем базовому классу
    unknown .code = \PassOptionsToClass{\CurrentOption}{report}
}

% Обработка опций класса
\ProcessKeyOptions


% Загрузка базового класса
\LoadClass[twoside,10pt]{report}

%*******************
% Константы
%*******************
\str_const:Nn \c_esgi_journal_name_str  { Экономические и социально-гуманитарные исследования }
\str_const:Nn \c_esgi_journal_name_en_str  { Economic and Social Research }
\str_const:Nn \c_esgi_journal_name_transl_str  { Ekonomicheskie i sotsial'no-gumanitarnye issledovaniya }
\str_const:Nn \c_esgi_doi_prefix_str  { 10.24151/2409-1073 }

%*******************
% Цвета
%*******************
\RequirePackage[dvipsnames]{xcolor}

\bool_if:NTF \g_esgi_color_bool
  {
    \definecolor{colorMain}{HTML}{001D55}
    \definecolor{colorURL}{HTML}{0b0147}
    \definecolor{colorTbGray}{HTML}{E6E6E6}
  }
  {
    \colorlet{colorMain}{Black}
    \colorlet{colorURL}{Black}
    \colorlet{colorTbGray}{White}
  }

\definecolor{colorTbLineColor}{HTML}{606060}

\RequirePackage{refcount}
\setrefcountdefault{-1}


%*******************
% размеры и поля
%*******************
\RequirePackage[paperheight=290mm,
            paperwidth=205mm,
            top=24mm,
            bottom=30mm,
            left=30mm,
            right=20mm]{geometry}

\RequirePackage{changepage}


\RequirePackage{polyglossia}
\setmainlanguage[babelshorthands=true]{russian}
\setotherlanguages{english}


%*******************
% шрифты
%*******************

\RequirePackage{fontspec}

\RequirePackage{FiraSans}
\RequirePackage{FiraMono}

\setmainfont{Newton}[
Extension = .otf,
UprightFont = *-Regular,
BoldFont = *-Bold,
ItalicFont = *-Italic,
BoldItalicFont = *-BoldItalic
]

% nbsp в Newton слишком широкий
\DeclareRobustCommand{\nobreakspace}{\leavevmode\nobreak\ }

\newfontfamily{\cyrillicfontsf}{FiraSans}

\RequirePackage{marvosym} % символ конверта

\RequirePackage{microtype}
\RequirePackage{indentfirst}

%*******************
% формулы
%*******************
%\RequirePackage{icomma} %запятая в десятичных дробях (зацикливается!)
\RequirePackage{amsmath}
\RequirePackage{mathtools}
%\RequirePackage{amssymb} % символы есть в Erewhon
\RequirePackage[math-style=ISO]{unicode-math}
\setmathfont{Erewhon Math}[Scale=MatchLowercase, StylisticSet={4}]


% уменьшить вертикальные отступы в выключных формулах
\setlength{\abovedisplayskip}{3pt}
\setlength{\belowdisplayskip}{3pt}


\RequirePackage{siunitx}
\sisetup{detect-all, range-units = single, range-phrase= \text{--}, per-mode=symbol, output-decimal-marker = {,}}

% прямые начертания для констант, i и d
\def\eu{\ensuremath{\mathrm{e}}}
\def\iu{\ensuremath{\mathrm{i}}}
\def\du{\ensuremath{\mathrm{d}}}


%*******************
% графика
%*******************

% Пути к каталогам с изображениями
\RequirePackage{graphicx} % Вставка картинок и дополнений
\graphicspath{{images/}}



%*******************
% прочее
%*******************

\RequirePackage{titlecaps} % для Title Case в цитировании
\Addlcwords{for a is but and with of in as the etc on to if an}
\RequirePackage[nodisplayskipstretch]{setspace} % для управления межстрочным
\def\setmainlinespread{\setstretch{1.1}}
\RequirePackage{float} % Расширенное управление плавающими объектами
\RequirePackage{placeins} % для \FloatBarrier 
\RequirePackage{multicol} % Многоколоночная верстка



\RequirePackage{lscape} % повернутые страницы

% вставка пустой страницы
\RequirePackage{afterpage}

\NewDocumentCommand {\blankpage} {}{
    \null
    \thispagestyle{empty}
    \newpage}

% сноска без маркера
\NewDocumentCommand {\blfootnote} {m}{
  \begingroup
  \renewcommand\thefootnote{}\footnote{#1}
  \addtocounter{footnote}{-1}
  \endgroup
}    

% отступ от маркера в сноске
\long\def\@makefntext#1{
  \parindent 1em\noindent\hb@xt@ 1.8em{\hss\@makefnmark}~#1
}


%*******************
% Списки
%*******************
\RequirePackage{enumitem}
% Используем короткое тире (endash) для ненумерованных списков
\renewcommand{\labelitemi}{\normalfont{--}}

\setlist{nosep, nolistsep, topsep=0pt, labelindent=*,leftmargin=*}

% счетчик кириллицей
\AddEnumerateCounter{\asbuk}{\russian@alph}{щ}

%*******************
% стиль подписей к рисункам и таблицам
%*******************
\RequirePackage[labelfont={small,it}, textfont={small}, labelsep=period]{caption}
\RequirePackage[lang=english]{bicaption} % двойные подписи для объектов
\captionsetup{justification=raggedright, singlelinecheck=false}
%\captionsetup{format=plain, justification=justified, font=small, labelfont=it}

\captionsetup[bi-first]{lang=russian}
\captionsetup[bi-second]{lang=english}

\captionsetup[figure][bi-first]{name=Рис.}
\captionsetup[figure][bi-second]{name=Fig.}

% subfigure
%[labelformat=simple, subrefformat=simple]
\RequirePackage{subcaption}

%\renewcommand\thesubfigure{\alph{subfigure})}

%\DeclareCaptionLabelSeparator{cbrak}{)}
\DeclareCaptionLabelFormat{mysublabelfmt}{\alph{sub\@captype})}

\captionsetup[sub]{labelformat=mysublabelfmt}


%*******************
% таблицы
%*******************

\RequirePackage{tabularray}
\NewTblrTheme{esgi}{
    %\SetTblrStyle{firsthead}{font=\bfseries}
    \SetTblrStyle{caption-tag}{font=\small\itshape}
    \SetTblrStyle{caption-text}{font=\small}
    \SetTblrStyle{contfoot-text}{font=\small}
    \SetTblrStyle{conthead-text}{font=\small}
    \SetTblrStyle{caption}{hang=0pt}
    \SetTblrStyle{head}{hang=0pt}
    \SetTblrStyle{conthead}{hang=0pt}
    \SetTblrStyle{remark-tag}{font=\footnotesize}
    \SetTblrStyle{remark-sep}{font=\itshape\footnotesize}
    \SetTblrStyle{remark-text}{font=\footnotesize}
}

\DefTblrTemplate{capcont}{default}{%
  \par
  \UseTblrTemplate {caption-tag}{default}%
  \UseTblrTemplate {caption-sep}{default}%
  \UseTblrTemplate {caption-text}{default}
  \UseTblrTemplate {conthead-text}{default}
  \par
}

\DefTblrTemplate{caption-sep}{default}{.\enskip}
%\DefTblrTemplate{contfoot-text}{default}{Продолжение на следующей странице}
\DefTblrTemplate{contfoot-text}{default}{}
\DefTblrTemplate{conthead-text}{default}{(Продолжение таблицы)}

%*******************
% Заголовки
%*******************
\RequirePackage[pagestyles,explicit]{titlesec}
\RequirePackage{titletoc}

% \titleformat{command}[shape]{format}{label}{sep}{before-code}[after-code]

\titleformat{\chapter}[block]
  {\normalfont\Large\bfseries\filcenter\color{colorMain}}
  {\parbox{0.8\textwidth}{\filcenter\MakeUppercase{#1}}}
  {0pt}
  {}
  []

\titleclass{\chapter}{straight}
  
\titleformat{\section}[block]
{\setstretch{1.1}\normalfont\bfseries\filcenter\Large}
{#1}
{0em}
{}
[]
    
\titleformat{\subsection}[block]
{\color{black}\raggedright\normalfont\normalsize\bfseries}
{#1}
{0pt}
{}
[]

% https://tex.stackexchange.com/questions/706891/titlesec-explicit-stops-formatting-of-subsubsection
\setcounter{secnumdepth}{3}

\titleformat{\subsubsection}[block]
{\color{Black}\raggedright\normalsize\itshape\bfseries}
{#1}
{0pt}
{}
[]

\titleformat{name=\subsubsection,numberless}[block]
{\color{Black}\raggedright\normalsize\itshape\bfseries}
{#1}
{0pt}
{}
[]

\titlespacing*{\section}
    {0pt} % left
    {3mm} % before
    {1em} % after
    
% titlesec добавляет много сверху, убираем
\titlespacing*{\chapter}
    {0pt} % left
    {-0.5in} % before
    {0pt} % after
    
\titlespacing*{\subsection}
{0pt} % left
{4pt} % before
{0pt} % after

\titlespacing*{\subsubsection}
{0pt} % left
{8pt} % before
{4pt} % after

% спец заголовки в editorial board

\RequirePackage{needspace}

%--- 2. Параметры отступов вокруг заголовков -----------------
%    Выбираем фиксированные величины, которые будем использовать в макросе.
%    Их удобно задавать через \baselineskip – тогда они масштабируются
%    вместе с размером шрифта.
\newlength{\edtskipabove}
\newlength{\edtskipbelow}
\setlength{\edtskipabove}{1.2\baselineskip} % отступ сверху
\setlength{\edtskipbelow}{0.6\baselineskip} % отступ снизу

%--- 3. Сам макрос заголовка ---------------------------------
%    • \needspace{<len>} гарантирует, что заголовок не будет разорван
%      между колонками (если в текущей колонке осталось меньше <len>,
%      LaTeX перейдёт в следующую колонку).  
%    • \addvspace добавляет вертикальный «клей», но не удваивает его,
%      если два заголовка идут подряд.
%    • \noindent\textbf{#1} – простое оформление без счётчиков и TOC.
\newcommand{\esgiEdtHead}[1]{%
  % 1) Не разрывать заголовок между колонками
  \needspace{3\baselineskip}% (заголовок + два абзаца «запас»)
  % 2) Вертикальный отступ сверху (если перед заголовком уже был
  %    вертикальный glue, \addvspace не удвоит его)
  \addvspace{\edtskipabove}%
  % 3) Сам заголовок
  \begin{center}
    \textbf{#1}\par%
  \end{center}
  % 4) Вертикальный отступ снизу
  \addvspace{\edtskipbelow}%
}

%*******************
% Стили в оглавлении
%*******************

\titlecontents{chapter}
[0pt]
{\addvspace{0.5em}\filcenter}
{\bfseries\normalsize}
{\bfseries\normalsize}%\hspace*{-9mm}
{}[\medskip]


\titlecontents{section}
[0pt]
{\addvspace{-0.3em}\filright}
{\footnotesize}
{\footnotesize}%\hspace*{-9mm}
{\titlerule*[0.3pc]{.}\footnotesize\contentspage}[\medskip]

% Запрет переносов
% см. https://tex.stackexchange.com/questions/430173/disable-hyphenation-in-toc
% не работает для частичных ToC
\renewcommand{\@tocrmarg}{2.55em plus1fil}


% переносы
\input{hyphenation.tex}

% Для главы убрать верхний колонтитул
%\assignpagestyle{\chapter}{mainch}

%*******************
% колонтитулы
%*******************


\newpagestyle{main}[\small]{
    %\setheadrule{0.6pt}%
    \sethead[]%                                                 even-left
            [\setmainlinespread \color{colorMain}\itshape \chaptertitle]%          even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\setmainlinespread \color{colorMain} \itshape \esgiAuthors}%                   odd-center
            {}\headrule
    \setfoot[\raisebox{-3.5mm}{\color{colorMain} \thepage}]%                                                 even-left
            [\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}
            ]%                even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}}%                   odd-center
            {\raisebox{-3.5mm}{\color{colorMain} \thepage}}\footrule %                        odd-right
            \renewcommand{\makeheadrule}{\color{colorMain} \rule[-.3\baselineskip]{\linewidth}{0.6pt}}
            \renewcommand{\makefootrule}{\color{colorMain} \rule{\linewidth}{0.6pt}}
  }

\newpagestyle{mainch}[\small]{
    %\setheadrule{0.6pt}%
    \sethead[]%                                                 even-left
            []%                                                 even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {}%                                                 odd-center
            {}\headrule
    \setfoot[\raisebox{-3.5mm}{\color{colorMain} \thepage}]%                                                 even-left
            [\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}]%                even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}}%                   odd-center
            {\raisebox{-3.5mm}{\color{colorMain} \thepage}}\footrule %                        odd-right
            \renewcommand{\makeheadrule}{\color{colorMain} \rule[-.3\baselineskip]{\linewidth}{0.6pt}}
            \renewcommand{\makefootrule}{\color{colorMain} \rule{\linewidth}{0.6pt}}
  }

\newpagestyle{front}[\small]{
    %\setheadrule{0.6pt}%
    \sethead[]%                                                 even-left
            []%                                                 even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {}%                                                 odd-center
            {}
    \setfoot[\raisebox{-3.5mm}{\color{colorMain} \thepage}]%                                                 even-left
            [\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}]%                even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}}%                   odd-center
            {\raisebox{-3.5mm}{\color{colorMain} \thepage}}\footrule %                        odd-right
            \renewcommand{\makefootrule}{\color{colorMain} \rule{\linewidth}{0.6pt}}
  }

\newpagestyle{info}[\small]{
    %\setheadrule{0.6pt}%
    \sethead[]%                                                 even-left
            [\setmainlinespread \color{colorMain}\itshape \chaptertitle]%                               even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\setmainlinespread \color{colorMain}\itshape \chaptertitle}%                               odd-center
            {}\headrule
    \setfoot[\raisebox{-3.5mm}{\color{colorMain} \thepage}]%                                                 even-left
            [\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}]%                even-center
            []%                                                 even-right
            {}%                                                 odd-left
            {\raisebox{-1.0\height}[0pt]{\setmainlinespread \begin{tabular}{c@{}}
              \color{colorMain} \itshape \c_esgi_journal_name_str{}~Т.~\g_esgi_vol_tl{}~№~\g_esgi_num_tl{}~(\g_esgi_year_tl{})\\
              \color{colorMain} \itshape \c_esgi_journal_name_en_str{}~\g_esgi_vol_tl{}.\g_esgi_num_tl{}~(\g_esgi_year_tl{})
            \end{tabular}}}%                   odd-center
            {\raisebox{-3.5mm}{\color{colorMain} \thepage}}\footrule %                        odd-right
            \renewcommand{\makeheadrule}{\color{colorMain} \rule[-.3\baselineskip]{\linewidth}{0.6pt}}
            \renewcommand{\makefootrule}{\color{colorMain} \rule{\linewidth}{0.6pt}}
  }




%*************
% нумерация
%*************
\RequirePackage{chngcntr}
\counterwithout{equation}{chapter}
\counterwithout{figure}{chapter}
\counterwithout{table}{chapter}

%*******************
% висяки и переносы
%*******************
\hyphenpenalty=600 % default = 50
%\RequirePackage{lua-widow-control}
%\lwcsetup{balanced}

%\clubpenalty=8000
%\widowpenalty=8000
%подавление переносов между страницами
\brokenpenalty=9000\relax

% автоматизация запрета на отрыв предлогов
\RequirePackage{luavlna}
\singlechars{russian}{ВСАКИОУвсакиоу}


%*******************
% hyperref
%*******************

%\PassOptionsToPackage{hyphens}{url}

\RequirePackage[final,
pdfauthor={\c_esgi_journal_name_str{}},
pdftitle={\g_esgi_year_tl{} Т. \g_esgi_vol_tl{}. № \g_esgi_num_tl{}.}, luatex]{hyperref}

\hypersetup{
    unicode=true,
    colorlinks=true,
    linkcolor=colorURL,
    citecolor=colorURL,
    filecolor=colorURL,
    urlcolor=colorURL
}

\urlstyle{rm}


%*******************
% макросы
%*******************

% Хуки
% удерживать pagestyle в Оглавлении
\AtBeginDocument{\addtocontents{toc}{\protect\thispagestyle{front}}}

% 1 = дата поступления в редакцию, 2 = дата рецензирования
\NewDocumentCommand { \esgiDates } { m m }{
    \vspace{1em}
    \begin{flushleft}
      \small
      Статья~поступила~в~редакцию~#1,~одобрена~после~рецензирования~#2.

      \textenglish{The~article~was~submitted~#1,~approved~after~reviewing~#2.} \par
    \end{flushleft}
}




% журнал
\NewDocumentCommand{ \esgiJournal } {} {
  \file_input:n { pages/esgi_title.tex }
  
  \setcounter{page}{2}
  \pagestyle{front}
  \file_input:n { pages/esgi_editorial_board.tex}
  \file_input:n { pages/esgi_editorial_board_en.tex}
  \clearpage

  \setstretch{.9}
  \small

  \enlargethispage{\baselineskip}
  \esgiPrintRuCont
  \englishtableofcontents
  \setmainlinespread
  \normalsize
  \clearpage
  \pagestyle{main}
  \file_input:n { content.tex }
}

% разрыв колонки
\NewDocumentCommand { \newcol } {} { \vfill\null\columnbreak }