MAIN := thesis-v2

.PHONY: all pdf figures clean

all: pdf

# pdfLaTeX and BibTeX, the engine this manuscript already uses.
# latexmk repeats the passes that minitoc, the table of contents, and the bibliography need.
pdf:
	latexmk -pdf -interaction=nonstopmode -file-line-error -halt-on-error $(MAIN).tex

# Figures under Chapters/ are exported PDF, PNG, and JPEG files.
# This repository has no figure scripts.
figures:
	@echo "No figure scripts. Figures under Chapters/ are committed exports."

clean:
	latexmk -c $(MAIN).tex
	rm -f $(MAIN).maf $(MAIN).mtc $(MAIN).mtc[0-9] $(MAIN).mtc[0-9][0-9] \
	      $(MAIN).soc $(MAIN).loc $(MAIN).loa $(MAIN).brf
	rm -f $(MAIN).pdf
