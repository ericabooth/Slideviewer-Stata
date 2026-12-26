# slideviewer for Stata

**Shows a folder of SMCL files as slides, one at a time, in the Stata Viewer.**

[![Stata Version](https://img.shields.io/badge/Stata-16+-blue.svg)](https://www.stata.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Overview

`slideviewer` turns a folder of [SMCL](https://www.stata.com/help.cgi?smcl) files into a slide deck or tutorial that opens in the Stata Viewer. It works out the order of the slides from their file names and adds the links between them, so you do not type "Next" and "Previous" links in every file. It needs Stata 16 or newer.

- `next`, `prev`, `first`, and `last` move through the slides in alphabetical order.
- `navbar` adds a line of links (`[First] [Prev] [TOC] [Next] [Last]`) above and below each slide.
- `slideviewer toc` opens a clickable table of contents of all `.smcl` files in the folder.
- `slideviewer` remembers the folder and the current slide until the end of the Stata session. Give the full path if you will change the working directory.

## Install

```stata
ssc install slideviewer
```

To install the development version from this repository instead:

```stata
net install slideviewer, from("https://raw.githubusercontent.com/ericabooth/Slideviewer-Stata/main/") replace
discard
which slideviewer
help slideviewer
```

To install by hand instead, copy `slideviewer.ado` and `slideviewer.sthlp` into your
PLUS or PERSONAL ado folder.

## Example

1. Create a folder named `myslides` with these files: `01_intro.smcl`, `02_data.smcl`, and `03_results.smcl`.

2. Open the first slide with the navigation links:

   ```stata
   slideviewer first, subdir("myslides") navbar
   ```

3. Move through the slides with the links on the screen, or by command:

   ```stata
   slideviewer next, navbar
   slideviewer toc, navbar
   ```

## Keywords and options

### Keywords
| Keyword | Action |
| :--- | :--- |
| `next` | Opens the next slide in alphabetical order. |
| `prev` | Opens the previous slide in alphabetical order. |
| `first` | Opens the first slide. |
| `last` | Opens the last slide. |
| `toc` | Opens a clickable table of contents. |

In the alphabetical order, names that start with a capital letter come before names that start with a small letter. Keywords are not case sensitive. A slide name is matched to the file on disk without regard to case, and the on-disk spelling is remembered, so `slideviewer results` opens `Results.smcl` and `next` continues from it. Quote a name that contains a comma. To open a slide whose name is a keyword, such as `toc.smcl`, type the name with `.smcl`.

### Options
| Option | Description |
| :--- | :--- |
| `subdir(path)` | Sets the directory containing your `.smcl` files. Quotes, spaces, and a leading `~` are fine; a folder that does not exist stops with error 601. Each use starts the deck over, so leave it out when you type `next` or `prev`. |
| `navbar` | Adds the links [First] [Prev] [TOC] [Next] [Last] above and below the slide. Slides opened from these links have them too; repeat the option when you type a command. |
| `post` | Stores the name of the slide just shown in `r(lastslide)` (and the global `$totalscore` in `r(totalscore)`). |
| `clear` | Forgets the folder and the current slide. |

### Stored results
With `post`: `r(lastslide)` (the slide just shown) and `r(totalscore)` (a copy of the global `$totalscore`, empty unless your tutorial slides set it).

## Changelog

- **2.0.4** (2026-12-27): slide names may be quoted, may contain commas, and may be the same as a keyword.
- **2.0.3** (2026-12-24): the table of contents and the slides with `navbar` open with SMCL formatting.
- **2.0.2** (2026-11-09): slide names are matched to files without regard to case, so `next`, `prev`, and table-of-contents links work with mixed-case names. `subdir()` accepts backslashes.
- **2.0.1** (2026-11-09): `subdir()` accepts quoted paths and a leading `~`, and a missing folder is an error. `navbar` copies slide text exactly as written.
- **2.0** (May 2026): rewrite for Stata 16 and later, with keywords, a table of contents, and a navigation bar.

## Author

Eric A. Booth, Sr Researcher, Texas 2036 ([eric.a.booth@gmail.com](mailto:eric.a.booth@gmail.com)),
[www.eric-booth.com](http://www.eric-booth.com)

## License

MIT. See [LICENSE](LICENSE).
