\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{caltech_thesis}
              [2026/12/03 v1.0 HCMUS FET Thesis class (adapted from Caltech template)]

% Load memoir (A4, two-sided printing, no forced blank pages before chapters)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{memoir}}
\ProcessOptions\relax
\LoadClass[a4paper,12pt,twoside,openany]{memoir}

\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{longtable}
\RequirePackage{array}
\RequirePackage{indentfirst}

% =========================================================================
% 1. PAGE GEOMETRY (A4, top/bottom/right = 2cm, left/inner = 2.5cm)
% =========================================================================
\RequirePackage[
  a4paper,
  top=2cm,
  bottom=2cm,
  left=2.5cm,
  right=2cm,
  footskip=0.8cm,
  headheight=17pt,
  headsep=0.5cm
]{geometry}

% =========================================================================
% 2. TYPOGRAPHY: 13pt base font & 1.5 line spacing
% =========================================================================
\renewcommand{\normalsize}{\@setfontsize\normalsize{13pt}{15.6pt}%
  \abovedisplayskip 12pt \@plus3pt \@minus6pt%
  \abovedisplayshortskip \z@ \@plus3pt%
  \belowdisplayshortskip 7pt \@plus3.5pt \@minus3pt%
  \belowdisplayskip \abovedisplayskip
  \let\@listi\@listI}
\renewcommand{\small}{\@setfontsize\small{11.5pt}{14pt}}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{10.5pt}{12.5pt}}
\renewcommand{\scriptsize}{\@setfontsize\scriptsize{9pt}{11pt}}
\renewcommand{\tiny}{\@setfontsize\tiny{7.5pt}{9pt}}
\renewcommand{\large}{\@setfontsize\large{14pt}{17pt}}
\renewcommand{\Large}{\@setfontsize\Large{16pt}{19.5pt}}
\renewcommand{\LARGE}{\@setfontsize\LARGE{18pt}{22pt}}
\renewcommand{\huge}{\@setfontsize\huge{20pt}{24pt}}
\renewcommand{\Huge}{\@setfontsize\Huge{24pt}{29pt}}
\normalsize
\setlength{\onelineskip}{\baselineskip}

% Line spacing (Word 1.5 lines for 13pt Times New Roman: ~22.5pt baseline skip)
\setSpacing{1.45}
\setlength{\parindent}{1cm}
\setlength{\parskip}{6pt}

% =========================================================================
% 3. PAGE STYLE: page number at bottom-right of every numbered page
% =========================================================================
\makepagestyle{thesispage}
\makeoddhead{thesispage}{}{}{}
\makeevenhead{thesispage}{}{}{}
\makeoddfoot{thesispage}{}{}{\thepage}
\makeevenfoot{thesispage}{}{}{\thepage}
\pagestyle{thesispage}
\aliaspagestyle{chapter}{thesispage}

% Avoid blank pages between frontmatter and mainmatter
\renewcommand{\frontmatter}{%
  \clearpage
  \@mainmatterfalse
  \pagenumbering{roman}%
  \setcounter{page}{1}%
  \pagestyle{thesispage}%
}
\renewcommand{\mainmatter}{%
  \clearpage
  \@mainmattertrue
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{thesispage}%
}

% =========================================================================
% 4. VIETNAMESE LABELS, TOC, LOF, LOT
% =========================================================================
\newcommand{\setvietnameselabels}{%
  \renewcommand{\chaptername}{Chương}%
  \renewcommand{\appendixname}{Phụ lục}%
  \renewcommand{\contentsname}{MỤC LỤC}%
  \renewcommand{\listfigurename}{DANH SÁCH HÌNH}%
  \renewcommand{\listtablename}{DANH SÁCH BẢNG}%
  \renewcommand{\figurename}{Hình}%
  \renewcommand{\tablename}{Bảng}%
  \renewcommand{\bibname}{TÀI LIỆU THAM KHẢO}%
}
\setvietnameselabels
\AfterEndPreamble{%
  \ifdef{\captionsvietnamese}{\gappto\captionsvietnamese{\setvietnameselabels}}{}%
  \setvietnameselabels
}

\setcounter{secnumdepth}{3} % Number down to 1.1.1.1
\setcounter{tocdepth}{2}    % Show Chapter, 1.1, 1.1.1 in TOC

\providecommand{\phantomsection}{}

% TOC formatting (Arabic numbering: Chương 1., 1.1, 1.1.1)
\addtocontents{toc}{\protect\SingleSpacing}
\addtocontents{lof}{\protect\SingleSpacing}
\addtocontents{lot}{\protect\SingleSpacing}

\setlength{\cftbeforechapterskip}{6pt}
\renewcommand{\chapternumberline}[1]{\chaptername\space #1.\space}
\renewcommand{\cftchapterfont}{\bfseries}
\renewcommand{\cftchapterpagefont}{\bfseries}
\renewcommand{\cftchapterdotsep}{\cftdotsep}

\setlength{\cftsectionindent}{1.2em}
\setlength{\cftsectionnumwidth}{2.5em}
\setlength{\cftsubsectionindent}{3.7em}
\setlength{\cftsubsectionnumwidth}{3.2em}

% LOF / LOT formatting
\setlength{\cftfigureindent}{0pt}
\setlength{\cftbeforefigureskip}{3pt}
\renewcommand{\cftfiguredotsep}{\cftdotsep}
\renewcommand{\cftfigurepresnum}{Hình\space}
\renewcommand{\cftfigureaftersnum}{:\space}
\settowidth{\cftfigurenumwidth}{Hình 9.99:\space}

\setlength{\cfttableindent}{0pt}
\setlength{\cftbeforetableskip}{3pt}
\renewcommand{\cfttabledotsep}{\cftdotsep}
\renewcommand{\cfttablepresnum}{Bảng\space}
\renewcommand{\cfttableaftersnum}{:\space}
\settowidth{\cfttablenumwidth}{Bảng 9.99:\space}

% Captions: bold label + colon
\captionnamefont{\bfseries\small}
\captiontitlefont{\small}
\captiondelim{: }
\captionstyle[\centering]{\raggedright}

% Switch TOC prefix to "Phụ lục" in \appendix
\apptocmd{\appendix}{%
  \addtocontents{toc}{%
    \protect\renewcommand{\protect\chaptername}{Phụ lục}%
  }%
}{}{}

% =========================================================================
% 5. CHAPTER & SECTION HEADINGS (unified 1.; 1.1; 1.1.1 hierarchy)
% =========================================================================
\newif\if@hcmusnumchap
\makechapterstyle{hcmus}{%
  \chapterstyle{default}%
  \setlength{\beforechapskip}{0pt}%
  \setlength{\midchapskip}{0pt}%
  \setlength{\afterchapskip}{18pt}%
  \renewcommand*{\chapnamefont}{\SingleSpacing\bfseries\Large}%
  \renewcommand*{\chapnumfont}{\SingleSpacing\bfseries\Large}%
  \renewcommand*{\chaptitlefont}{\SingleSpacing\bfseries\Large}%
  \renewcommand*{\printchaptername}{\global\@hcmusnumchaptrue}%
  \renewcommand*{\chapternamenum}{}%
  \renewcommand*{\printchapternum}{}%
  \renewcommand*{\afterchapternum}{}%
  \renewcommand*{\printchapternonum}{\global\@hcmusnumchapfalse}%
  \renewcommand*{\printchaptertitle}[1]{%
    \centering\chaptitlefont
    \if@hcmusnumchap
      \MakeUppercase{\@chapapp}\space\thechapter.\space
    \fi
    \MakeUppercase{##1}%
  }%
}
\chapterstyle{hcmus}

% Unnumbered chapter that appears in TOC
\newcommand{\extrachapter}[2][\@empty]{%
  \clearpage
  \phantomsection
  \chapter*{#2}%
  \addcontentsline{toc}{chapter}{\ifx#1\@empty{#2}\else{#1}\fi}%
}

% Section headings: 14pt bold -> 13pt bold -> 13pt bold italic
\setsecheadstyle{\SingleSpacing\bfseries\large\raggedright}
\setbeforesecskip{1.0\onelineskip}
\setaftersecskip{0.35\onelineskip}

\setsubsecheadstyle{\SingleSpacing\bfseries\normalsize\raggedright}
\setbeforesubsecskip{0.8\onelineskip}
\setaftersubsecskip{0.25\onelineskip}

\setsubsubsecheadstyle{\SingleSpacing\bfseries\itshape\normalsize\raggedright}
\setbeforesubsubsecskip{0.6\onelineskip}
\setaftersubsubsecskip{0.2\onelineskip}

% =========================================================================
% 6. METADATA COMMANDS FOR HCMUS KLTN
% =========================================================================
\newcommand{\governingbody}[1]{\gdef\@governingbody{#1}}
\governingbody{ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH}

\newcommand{\university}[1]{\gdef\@university{#1}}
\university{TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN}

\newcommand{\faculty}[1]{\gdef\@faculty{#1}}
\faculty{KHOA ĐIỆN TỬ - VIỄN THÔNG}

\newcommand{\thesistype}[1]{\gdef\@thesistype{#1}}
\thesistype{KHÓA LUẬN TỐT NGHIỆP CỬ NHÂN}

\newcommand{\thesistypelower}[1]{\gdef\@thesistypelower{#1}}
\thesistypelower{khóa luận tốt nghiệp}

\newcommand{\field}[1]{\gdef\@field{#1}}
\field{KỸ THUẬT ĐIỆN TỬ - VIỄN THÔNG}

% Leave empty (\major{}) if thuộc chương trình đề án (per official note)
\newcommand{\major}[1]{\gdef\@major{#1}}
\major{}

\newcommand{\englishtitle}[1]{\gdef\@englishtitle{#1}}
\englishtitle{[English Thesis Title]}

\newcommand{\studentid}[1]{\gdef\@studentid{#1}}
\studentid{[MSSV]}

\newcommand{\secondauthor}[1]{\gdef\@secondauthor{#1}}
\secondauthor{}
\newcommand{\secondstudentid}[1]{\gdef\@secondstudentid{#1}}
\secondstudentid{}

\newcommand{\advisor}[1]{\gdef\@advisor{#1}}
\advisor{[Học hàm/Học vị Họ và tên GVHD 1]}

\newcommand{\coadvisor}[1]{\gdef\@coadvisor{#1}}
\coadvisor{}

\newcommand{\city}[1]{\gdef\@city{#1}}
\city{Thành phố Hồ Chí Minh}

\newcommand{\thesisyear}[1]{\gdef\@thesisyear{#1}}
\thesisyear{2026}

% Optional cover logo (empty by default, matching official Word template)
\newcommand{\unilogo}[1]{\gdef\@unilogo{#1}}
\unilogo{}

% Committee info for Trang xác nhận chỉnh sửa
\newcommand{\defensedate}[1]{\gdef\@defensedate{#1}}
\defensedate{..... tháng ..... năm ......}
\newcommand{\committeechair}[1]{\gdef\@committeechair{#1}}
\committeechair{}
\newcommand{\committeesecretary}[1]{\gdef\@committeesecretary{#1}}
\committeesecretary{}
\newcommand{\committeememberA}[1]{\gdef\@committeememberA{#1}}
\committeememberA{}
\newcommand{\committeememberB}[1]{\gdef\@committeememberB{#1}}
\committeememberB{}
\newcommand{\committeememberC}[1]{\gdef\@committeememberC{#1}}
\committeememberC{}

% =========================================================================
% 7. COVER BORDER HELPER (Single solid border aligned to A4 margins)
% =========================================================================
\newcommand{\drawcoverborder}{%
  \begin{tikzpicture}[remember picture, overlay]
    \draw[line width=1pt]
      ([xshift=2.0cm, yshift=-1.5cm]current page.north west)
      rectangle
      ([xshift=-1.5cm, yshift=1.5cm]current page.south east);
  \end{tikzpicture}%
}

% =========================================================================
% 8. OFFICIAL FRONT PAGES (1) OUTER COVER, (2) INNER COVER,
%    (3) CONFIRMATION OF REVISION, (4) ACKNOWLEDGEMENTS,
%    (5) DECLARATION OF HONESTY, (6) VIETNAMESE & ENGLISH ABSTRACTS,
%    (8) LIST OF ABBREVIATIONS
% =========================================================================

% (1) TRANG BÌA NGOÀI (theo Mẫu trang bìa ngoài khóa luận - khổ 210x297)
\newcommand{\makeoutercover}{%
  \newgeometry{top=2cm,bottom=2cm,left=2.5cm,right=2cm,twoside=false}%
  \thispagestyle{empty}%
  \drawcoverborder
  \begingroup
    \SingleSpacing
    \setlength{\parindent}{0pt}%
    \vspace*{0.3cm}
    \begin{center}
      {\bfseries\large
        \@governingbody\par
        \@university\par
        \@faculty\par
      }
      \ifdefempty{\@unilogo}{\vspace{2.5cm}}{%
        \vspace{1.2cm}
        \includegraphics[height=3.2cm]{\@unilogo}\par
        \vspace{1.2cm}
      }
      {\bfseries\normalsize
        \@author
        \ifdefempty{\@secondauthor}{}{\\ \@secondauthor}\par
      }
    \end{center}
    \vspace{1.5cm}
    \hspace*{0.8cm}%
    \begin{minipage}{\dimexpr\textwidth-1.6cm\relax}
      \SingleSpacing
      \raggedright
      {\bfseries\Large\MakeUppercase{\@title}\par}
      \vspace{1.5cm}
      {\bfseries\large
        \MakeUppercase{\@thesistype}\par
        \vspace{0.3cm}
        NGÀNH \MakeUppercase{\@field}\par
        \ifdefempty{\@major}{}{%
          \vspace{0.2cm}
          CHUYÊN NGÀNH: \MakeUppercase{\@major}\par
        }%
      }
    \end{minipage}
    \vfill
    \begin{center}
      {\normalsize \@city\space -- Năm \@thesisyear\par}
      \vspace*{0.4cm}
    \end{center}
  \endgroup
  \restoregeometry
}

% (2) TRANG BÌA TRONG (theo Mẫu trang bìa trong)
\newcommand{\makeinnercover}{%
  \newgeometry{top=2cm,bottom=2cm,left=2.5cm,right=2cm,twoside=false}%
  \thispagestyle{empty}%
  \drawcoverborder
  \begingroup
    \SingleSpacing
    \setlength{\parindent}{0pt}%
    \vspace*{0.3cm}
    \begin{center}
      {\bfseries\large
        \@governingbody\par
        \@university\par
        \@faculty\par
      }
      \vspace{1.5cm}
      {\bfseries\large
        \MakeUppercase{\@thesistype}\par
        \vspace{0.2cm}
        NGÀNH \MakeUppercase{\@field}\par
        \ifdefempty{\@major}{}{%
          \vspace{0.2cm}
          CHUYÊN NGÀNH: \MakeUppercase{\@major}\par
        }%
      }
    \end{center}
    \vspace{1.6cm}
    \hspace*{0.8cm}%
    \begin{minipage}{\dimexpr\textwidth-1.6cm\relax}
      \SingleSpacing
      \raggedright
      {\bfseries\Large\MakeUppercase{\@title}\par}
      \vspace{1.8cm}
      \setSpacing{1.35}
      \normalsize
      \textbf{Họ và tên sinh viên:} \@author\par
      \textbf{Mã số SV:} \@studentid\par
      \ifdefempty{\@secondauthor}{}{%
        \vspace{0.3cm}
        \textbf{Họ và tên sinh viên:} \@secondauthor\par
        \textbf{Mã số SV:} \@secondstudentid\par
      }%
      \vspace{1.0cm}
      \textbf{NGƯỜI HƯỚNG DẪN KHOA HỌC:}\par
      \hspace*{0.5cm}1. \@advisor\par
      \ifdefempty{\@coadvisor}{}{%
        \hspace*{0.5cm}2. \@coadvisor\par
      }%
    \end{minipage}
    \vfill
    \begin{center}
      {\normalsize \@city\space -- Năm \@thesisyear\par}
      \vspace*{0.4cm}
    \end{center}
  \endgroup
  \restoregeometry
}

% (3) TRANG XÁC NHẬN CHỈNH SỬA (đưa vào báo cáo hoàn chỉnh sau khi bảo vệ)
\newcommand{\makeconfirmationpage}{%
  \clearpage
  \thispagestyle{empty}%
  \begingroup
    \setSpacing{1.35}
    \setlength{\parindent}{0pt}%
    \setlength{\parskip}{6pt}%
    \begin{center}
      {\bfseries\large XÁC NHẬN HOÀN TẤT CHỈNH SỬA BÁO CÁO TỐT NGHIỆP\par}
    \end{center}
    \vspace{0.8cm}
    \large
    \textbf{TÊN ĐỀ TÀI:} \MakeUppercase{\@title}\par
    Tên tiếng Anh: \@englishtitle\par
    \vspace{0.5cm}
    Họ và tên sinh viên: \@author\par
    Mã số sinh viên: \@studentid\par
    \ifdefempty{\@secondauthor}{}{%
      Họ và tên sinh viên: \@secondauthor\par
      Mã số sinh viên: \@secondstudentid\par
    }%
    \vspace{0.5cm}
    \textbf{Hội đồng đánh giá họp ngày \@defensedate}\par
    \vspace{0.2cm}
    \begin{tabular}{@{}p{4.2cm}p{\dimexpr\textwidth-4.2cm-2\tabcolsep\relax}@{}}
      1. Chủ tịch: & \@committeechair \\[4pt]
      2. Thư ký:   & \@committeesecretary \\[4pt]
      3. Ủy viên:  & \@committeememberA \\[4pt]
      4. Ủy viên:  & \@committeememberB \\[4pt]
      5. Ủy viên:  & \@committeememberC \\
    \end{tabular}\par
    \vspace{0.6cm}
    Người hướng dẫn: \@advisor
    \ifdefempty{\@coadvisor}{}{;\ \@coadvisor}\par
    Xác nhận của người hướng dẫn:\par
    \vspace{3.5cm}
  \endgroup
  \clearpage
}

% (4) LỜI CẢM ƠN
\newenvironment{acknowledgements}
  {\extrachapter{LỜI CẢM ƠN}}
  {\clearpage}

% (5) TRANG CAM KẾT TÍNH TRUNG THỰC CỦA BÁO CÁO (theo Mẫu trang cam kết)
\newcommand{\makedeclarationpage}{%
  \extrachapter{CAM KẾT TÍNH TRUNG THỰC CỦA BÁO CÁO}%
  Tôi xin cam đoan những số liệu và kết quả nghiên cứu được trình bày trong \@thesistypelower{} là trung thực. Tôi cam kết không sao chép nội dung hay kết quả của các nghiên cứu khác đã được công bố. Những tài liệu tham khảo được tôi sử dụng trong báo cáo đã được trích dẫn một cách đầy đủ, rõ ràng về nguồn gốc theo quy định.\par
  Tôi xin chịu trách nhiệm nếu vi phạm các cam kết trên.\par
  \vspace{1.2cm}
  \hfill
  \begin{minipage}{6.5cm}
    \centering
    \textit{ký tên}\par
    \vspace{2.5cm}
    \@author
    \ifdefempty{\@secondauthor}{}{\\ \@secondauthor}\par
  \end{minipage}
  \clearpage
}

% (6) TÓM TẮT KHÓA LUẬN (Tiếng Việt & Tiếng Anh)
\newenvironment{tomtat}
  {\extrachapter{TÓM TẮT}}
  {\clearpage}

\renewenvironment{abstract}
  {%
    \extrachapter{ABSTRACT}%
    {\noindent\textbf{Title:} \textbf{\@englishtitle}\par\vspace{0.5\onelineskip}}%
  }
  {\clearpage\setvietnameselabels}

% (8) DANH SÁCH CHỮ VIẾT TẮT
\newenvironment{abbreviations}
  {%
    \extrachapter{DANH SÁCH CHỮ VIẾT TẮT}%
    \SingleSpacing
    \begin{longtable}{@{}>{\bfseries}p{3.2cm} p{\dimexpr\textwidth-3.2cm-2\tabcolsep\relax}@{}}
      \toprule
      Chữ viết tắt & \textbf{Nghĩa đầy đủ} \\
      \midrule\endfirsthead
      \toprule
      Chữ viết tắt & \textbf{Nghĩa đầy đủ} \\
      \midrule\endhead
      \bottomrule\endfoot
  }
  {%
    \end{longtable}%
    \clearpage
  }

% =========================================================================
% 9. BIBLIOGRAPHY INTEGRATION (biblatex / IEEE)
% =========================================================================
\nobibintoc
\AtBeginDocument{%
  \@ifpackageloaded{biblatex}{%
    \AtBeginBibliography{\SingleSpacing\emergencystretch=2em}%
    \setlength{\bibitemsep}{6pt}%
    % In đậm tên sách và tên bài báo (kèm ngoặc kép) theo mẫu §I.8
    \DeclareFieldFormat{title}{\mkbibbold{#1}}%
    \DeclareFieldFormat[article,inbook,incollection,inproceedings,online,patent,thesis,unpublished]{title}{\mkbibquote{\mkbibbold{#1\isdot}}}%
  }{}%
}

\endinput
