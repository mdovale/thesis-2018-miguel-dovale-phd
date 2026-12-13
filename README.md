# Optical Cavities for Optical Atomic Clocks, Atom Interferometry and Gravitational-Wave Detection

PhD thesis of Miguel Dovale Álvarez, University of Birmingham.

Submitted September 2018. The research was carried out from September 2014 to September 2018 in the School of Physics and Astronomy, with the experimental cavity work undertaken at the National Physical Laboratory. The University of Birmingham library catalogues the thesis as a 2019 PhD. Supervisors recorded on the library record: Andreas Freise and Conor Mow-Lowry. Support from the Defence Science and Technology Laboratory is acknowledged in the thesis.

This repository is the university library copy: the author manuscript deposited with the library. `make pdf` typesets that manuscript.

## University of Birmingham library

[UBIRA ETheses record 8851](https://etheses.bham.ac.uk/id/eprint/8851/)

The deposited PDF on that record is the library’s copy of the thesis (`Dovale_Alvarez19PhD.pdf`, marked there as all rights reserved). This repository contains the LaTeX sources of that manuscript. The built `thesis-v2.pdf` is a local build product and is not committed.

```bibtex
@phdthesis{DovaleAlvarez2018,
  author = {Dovale Álvarez, Miguel},
  title  = {Optical Cavities for Optical Atomic Clocks, Atom Interferometry and Gravitational-Wave Detection},
  school = {University of Birmingham},
  year   = {2018},
  month  = sep,
  type   = {Ph.D. thesis},
  note   = {Submitted September 2018. Catalogued by the University of Birmingham Library in 2019},
  url    = {https://etheses.bham.ac.uk/id/eprint/8851}
}
```

## Springer monograph

In 2019 the thesis was published as a monograph in the series Springer Theses: Recognizing Outstanding Ph.D. Research. Springer records it as nominated as an outstanding Ph.D. thesis by the University of Birmingham. That book is a separate publication. Its text and the publisher’s PDF are not in this repository.

- Title: Optical Cavities for Optical Atomic Clocks, Atom Interferometry and Gravitational-Wave Detection
- Author: Miguel Dovale Álvarez
- Publisher: Springer International Publishing, Cham, 2019
- Series: Springer Theses
- DOI: [10.1007/978-3-030-20863-9](https://doi.org/10.1007/978-3-030-20863-9)
- Springer Nature Link: <https://link.springer.com/book/10.1007/978-3-030-20863-9>
- Print ISBN: 978-3-030-20862-2
- eBook ISBN: 978-3-030-20863-9

```bibtex
@book{DovaleAlvarez2019,
  author    = {Dovale Álvarez, Miguel},
  title     = {Optical Cavities for Optical Atomic Clocks, Atom Interferometry and Gravitational-Wave Detection},
  series    = {Springer Theses},
  publisher = {Springer International Publishing},
  address   = {Cham},
  year      = {2019},
  doi       = {10.1007/978-3-030-20863-9},
  isbn      = {978-3-030-20862-2},
  url       = {https://doi.org/10.1007/978-3-030-20863-9}
}
```

## Build

The manuscript uses the standard `book` class, B5 paper, pdfLaTeX, and BibTeX. The bibliography style `JHEP.bst` is included. A current TeX Live is enough; the 2018 MacTeX package list that shipped with the sources is in the file `README`.

```sh
make        # same as make pdf
make pdf    # typeset thesis-v2.pdf
make clean  # remove LaTeX intermediates and thesis-v2.pdf
make figures
```

`make pdf` runs `latexmk -pdf`, which calls pdfLaTeX and BibTeX for as many passes as the table of contents, the mini-tables of contents, and the bibliography need.

The sources were written for MacTeX 2018. This tree is checked with TeX Live 2026. Line breaks and spacing can differ from the PDF deposited in the library.

## Figures

`make figures` does not regenerate figures. Every figure the thesis includes is already exported and committed under `Chapters/`. The exports are PDF, PNG, and JPEG. The tools that produced them (plots, CAD, photographs, and COMSOL) are not part of this repository.

Three figure paths in `chapter_2.tex` used a `.JPG` extension while the files on disk are `.jpg` (`heat-shields`, `heat-shields-photo`, `vacuum-chamber-photo`). Those paths were aligned with the filenames so the manuscript resolves the same images on a case-sensitive filesystem.

The manuscript loads `changes` with the `final` option, so `\added{...}` prints its text and hides the editorial remark. TeX Live 2026 ships `changes` v4, which does not load under the 2018 preamble and which expands that text inside its key-value parser (a leading `~\cite` then aborts the run). `packages.tex` clears the old `comment` command name and defines `\added` to print its text. The printed thesis matches the final-mode result.

`bib-thesis.bib` had two BibTeX errors that stopped the bibliography. A second `Johnson2015` entry repeated the first, and BibTeX kept only the first; the duplicate was removed. The `Voyager` author list had a comma before `and`, which BibTeX rejected even though the formatted names were already complete; that comma was removed. The formatted bibliography is unchanged.

A clean `make pdf` on TeX Live 2026 still reports warnings that were already in the sources: overfull boxes, three multiply-defined figure labels (`figure:ModeSeparation`, `figure:cavity_limits`, `figure:Finesse`), empty years on `Evans2015` and `ExtractionCavities`, and an end-of-run notice that a group was still open. Those were left as they are. Every figure file resolves, and the bibliography resolves.

## Sources

`thesis-v2.tex` is the root file. Chapters, appendices, the bibliography, logos, and `JHEP.bst` sit beside it. Figure files live under `Chapters/NPL/figures/`, `Chapters/AIFO/figures/`, `Chapters/GW/figures/`, and `Chapters/_Intro/figures/`.

The layout comes from two templates, as recorded in `README`: `thesis.tex` by Daniel D. Brown, and `thesis-v2.tex` by Pierre Fleury ([arXiv:1511.03702](https://arxiv.org/abs/1511.03702)). The template left its own title and author in the preamble (`\title`, `\author`, `\date`). Those commands are not printed; the cover page carries the thesis title and author. In this copy they are set to the thesis title, Miguel Dovale Álvarez, and September 2018, and `\hypersetup` writes that title and author into the PDF document info. The wording of the thesis is otherwise unchanged.

## Rights

The library record marks the deposited PDF as all rights reserved. This repository publishes the author-manuscript sources of that library copy. It does not grant a further license, and it does not include a `LICENSE` file. Rights in the Springer monograph stay with that publication.
