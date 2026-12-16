# Run inside `nix develop`, or use `make nix`.
# Uses latexmk when available; otherwise falls back to running pdflatex three times.
BOOKS = book1 book2 book3 book4
LATEXMK := $(shell command -v latexmk 2>/dev/null)

all: $(BOOKS)

$(BOOKS):
ifdef LATEXMK
	cd $@ && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
else
	cd $@ && for i in 1 2 3; do pdflatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null || { tail -40 main.log; exit 1; }; done
endif

nix:
	nix develop path:.. --command $(MAKE) all

clean:
	for b in $(BOOKS); do (cd $$b && rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk); done

.PHONY: all nix clean $(BOOKS)
