TYPST ?= typst
TYPST_FLAGS ?= --ignore-system-fonts --font-path fonts

SOURCES := slides.typ theme.typ design-tokens.typ
ASSETS  := $(wildcard assets/*.svg)
FIGURES := $(wildcard figures/*.svg figures/*.png)
FONTS   := $(wildcard fonts/*.ttf)

REVEAL_ASSETS := style.css vendor/reveal/dist/reset.css vendor/reveal/dist/reveal.css \
	vendor/reveal/dist/reveal.js vendor/reveal/plugin/notes.js \
	vendor/katex/katex.min.css vendor/katex/katex.min.js vendor/katex/auto-render.min.js \
	figures/wdr-costs.png figures/libreoffice-writer.png figures/custom-ui.png \
	figures/context-cloud.svg demo/index.html assets/wordmark-white.svg \
	assets/avatar-blue.svg $(FONTS) $(wildcard vendor/katex/fonts/*)

.PHONY: all reveal typst preview clean

all: reveal

reveal: index.html $(REVEAL_ASSETS)
	@printf 'Reveal.js deck ready: index.html\n'

preview: reveal
	open index.html

typst: slides.pdf

slides.pdf: $(SOURCES) $(ASSETS) $(FIGURES) $(FONTS)
	$(TYPST) compile $(TYPST_FLAGS) $< $@

clean:
	rm -f slides.pdf
