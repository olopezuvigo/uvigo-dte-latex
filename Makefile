DIRS := $(dir $(wildcard examples/*/main.tex))

all:
	@for d in $(DIRS); do echo "==> $$d"; (cd $$d && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex) || exit 1; done

clean:
	@for d in $(DIRS); do (cd $$d && latexmk -C); done

.PHONY: all clean
