.PHONY: all pdf clean distclean
all: pdf

pdf:
	latexmk -pdf -file-line-error -halt-on-error -interaction=nonstopmode main.tex
	cp main.pdf article.pdf

clean:
	latexmk -c main.tex

distclean:
	latexmk -C main.tex
	rm -f article.pdf
