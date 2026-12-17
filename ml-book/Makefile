# Run inside `nix develop`, or use `make nix`.
# latexmk decides on its own what needs rebuilding.
BOOKS = book1 book2 book3 book4

all: $(BOOKS)

$(BOOKS):
	cd $@ && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

nix:
	nix develop path:.. --command $(MAKE) all

clean:
	for b in $(BOOKS); do (cd $$b && rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk); done

.PHONY: all nix clean $(BOOKS)
