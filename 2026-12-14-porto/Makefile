TYPST ?= typst
TYPST_FLAGS ?= --ignore-system-fonts --font-path fonts

SOURCES := slides.typ theme.typ design-tokens.typ charts.typ
ASSETS  := $(wildcard assets/*.svg)
FIGURES := $(wildcard figures/*.svg)
FONTS   := $(wildcard fonts/*.ttf)

.PHONY: all clean

all: slides.pdf

slides.pdf: $(SOURCES) $(ASSETS) $(FIGURES) $(FONTS)
	$(TYPST) compile $(TYPST_FLAGS) $< $@

clean:
	rm -f slides.pdf
