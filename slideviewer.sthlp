{smcl}
{* *! version 2.0.4  27dec2026}{...}
{hline}
help for {hi:slideviewer}
{hline}

{title:Manage and navigate SMCL slides in the Stata Viewer}

{p 4 8 2} 
{cmd:slideviewer}
[{it:filename} | {it:keyword}]
[{cmd:,} {cmdab:s:ubdir}({it:path}) {cmd:navbar} {cmdab:p:ost} {cmd:clear}]

{title:Description}

{p 4 4 2}
{cmd:slideviewer} shows a folder of SMCL files as slides, one at a time, in the Stata Viewer.
It moves through the slides in alphabetical order. It can also open a clickable table of
contents and add a bar of navigation links to the slides.

{p 4 4 2}
Version 2.0.4 (27 December 2026) needs Stata 16 or newer and supports UTF-8 text.

{title:Navigation Keywords}

{p 4 4 2}
Instead of a filename, you can use the following keywords:

{p 4 8 2}
{cmd:next} {space 6} Opens the next slide in alphabetical order. Wraps to the first slide after the last. {p_end}
{p 4 8 2}
{cmd:prev} {space 6} Opens the previous slide in alphabetical order. Wraps to the last slide from the first. {p_end}
{p 4 8 2}
{cmd:first} {space 5} Opens the first slide in alphabetical order. {p_end}
{p 4 8 2}
{cmd:last} {space 6} Opens the last slide in alphabetical order. {p_end}
{p 4 8 2}
{cmd:toc} {space 7} Opens a clickable table of contents of all .smcl files in the subdirectory. {p_end}

{p 4 4 2}
In the alphabetical order, names that start with a capital letter come before names that start
with a small letter. Keywords are not case sensitive. A slide name (with or without {cmd:.smcl}) is matched to the
file on disk without regard to case, and the on-disk spelling is stored, so
{cmd:slideviewer results} opens {it:Results.smcl} and {cmd:next} continues from it.
Quote a name that contains a comma. To open a slide whose name is a keyword, such as
{it:toc.smcl}, type the name with {cmd:.smcl}.

{title:Options}

{p 4 8 2}
{cmdab:s:ubdir}({it:path}) defines the directory where the .smcl slides are stored. The path is
stored across calls until you change or clear it. The path may be quoted, may
contain spaces, and may start with {cmd:~} (expanded from your home folder). Give the full
path if you will change the working directory. Each use of {cmd:subdir()} starts the deck
over, also when it names the same folder, so leave it out when you type {cmd:next} or {cmd:prev}.
If the folder does not exist, {cmd:slideviewer} stops with error 601 and does not use another
folder. When no {cmd:subdir()} has been set, the default is a folder named
"ignore" in the current working directory. {p_end}

{p 4 8 2}
{cmd:navbar} adds the clickable links [First] [Prev] [TOC] [Next] [Last] above and below the
slide. {cmd:slideviewer} writes the slide and the links to a temporary SMCL file, so your own
slide files are not changed. Slide text is copied
verbatim, so macro references such as {cmd:`v'} or {cmd:$S_DATE} and lines with an odd number
of double quotes appear exactly as written. {p_end}

{p 4 8 2}
{cmdab:p:ost} stores the name of the current slide in {cmd:r(lastslide)}. It also returns
{cmd:r(totalscore)}, a copy of the global macro {cmd:$totalscore} (empty unless your tutorial
slides set it, for example to keep a running quiz score). {p_end}

{p 4 8 2}
{cmd:clear} clears the stored subdirectory and the stored name of the current slide. {p_end}

{title:Examples}

{marker mwe1}
{dlgtab:Example 1: Basic setup}

{p 4 4 2}
1. Create a folder named "myslides" in your current directory.{break}
2. Put these files in it: {it:slide1.smcl}, {it:slide2.smcl}, {it:slide3.smcl}.{break}
3. Start the viewer:

{p 8 12 2}{cmd:. slideviewer first, subdir("myslides")}{p_end}

{p 4 4 2}
Now you can navigate from the command line or via links in the slides:

{p 8 12 2}{cmd:. slideviewer next}{p_end}

{marker mwe2}
{dlgtab:Example 2: Using the Navigation Bar}

{p 4 4 2}
To open a slide with navigation links above and below it:

{p 8 12 2}{cmd:. slideviewer first, subdir("myslides") navbar}{p_end}

{p 4 4 2}
Every slide you open from these links has them as well. If you type the command instead,
repeat the option:

{p 8 12 2}{cmd:. slideviewer next, navbar}{p_end}

{marker mwe3}
{dlgtab:Example 3: Showing the table of contents}

{p 8 12 2}{cmd:. slideviewer toc}{p_end}

{p 4 4 2}
With {cmd:slideviewer toc, navbar}, each slide in the table opens with the navigation links.

{title:Stored results}

{p 4 4 2}With {cmd:post}, {cmd:slideviewer} stores in {cmd:r()}:{p_end}
{p 8 24 2}{cmd:r(lastslide)}{space 4}name of the slide just shown{p_end}
{p 8 24 2}{cmd:r(totalscore)}{space 3}contents of {cmd:$totalscore}{p_end}

{title:Changes}

{p 4 8 2}2.0.4 (27 December 2026): slide names may be quoted, may contain commas, and may
be the same as a keyword.{p_end}

{p 4 8 2}2.0.3 (24 December 2026): the table of contents and the slides with
{cmd:navbar} open with SMCL formatting.{p_end}

{p 4 8 2}2.0.2 (9 November 2026): slide names are matched to files without regard to
case, so {cmd:next}, {cmd:prev}, and table-of-contents links work with mixed-case
names. {cmd:subdir()} accepts backslashes.{p_end}

{p 4 8 2}2.0.1 (9 November 2026): {cmd:subdir()} accepts quoted paths and a leading
{cmd:~}, and a missing folder is an error. {cmd:navbar} copies slide text exactly as
written.{p_end}

{p 4 8 2}2.0 (May 2026): rewrite for Stata 16 and later, with keywords, a table of
contents, and a navigation bar.{p_end}

{title:Author}

{p 4 4 2}Eric A. Booth, Sr Researcher, Texas 2036 {break} 
         eric.a.booth@gmail.com {break} 
		 {browse "http://www.eric-booth.com"} {break}
		 {browse "https://github.com/ericabooth"}

{title:Also see}

{p 4 8 2}On-line: help for {help view}, {help smcl}{p_end}
