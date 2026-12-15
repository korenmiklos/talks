TYPST ?= typst
TYPST_FLAGS ?= --ignore-system-fonts --font-path fonts
OMP ?= omp
OMP_MODEL ?= pii-proxy/deepseek/deepseek-v4.1-flash

PROXY_DIR := $(CURDIR)/proxy
AGENT_DIR := $(CURDIR)/omp-agent
OMP_REAL  := $(shell realpath "$$(command -v $(OMP))")
OMP_DIR   := $(dir $(OMP_REAL))
OMP_BIN   := $(dir $(shell command -v $(OMP)))

SOURCES := slides.typ theme.typ design-tokens.typ
ASSETS  := $(wildcard assets/*.svg)
FIGURES := $(wildcard figures/*.svg figures/*.png figures/logos/*.svg)
FONTS   := $(wildcard fonts/*.ttf)

.PHONY: all clean proxy omp

all: slides.pdf

slides.pdf: $(SOURCES) $(ASSETS) $(FIGURES) $(FONTS)
	$(TYPST) compile $(TYPST_FLAGS) $< $@

proxy:
	cd proxy && npm start

omp:
	@cd proxy && env \
		-u ANTHROPIC_API_KEY -u ANTHROPIC_OAUTH_TOKEN \
		-u OPENAI_API_KEY -u GEMINI_API_KEY -u OPENROUTER_API_KEY \
		-u CEREBRAS_API_KEY -u GROQ_API_KEY -u XAI_API_KEY -u MISTRAL_API_KEY \
		PI_CODING_AGENT_DIR="$(AGENT_DIR)" \
		OMP_SANDBOX_ROOT="$(PROXY_DIR)" \
		sandbox-exec -f "$(CURDIR)/omp-sandbox.sb" \
			-D "HOME_DIR=$(HOME)" \
			-D "PROXY_DIR=$(PROXY_DIR)" \
			-D "AGENT_DIR=$(AGENT_DIR)" \
			-D "OMP_CACHE_DIR=$(HOME)/.omp/agent/cache" \
			-D "OMP_RUN_DIR=$(HOME)/.omp/run" \
			-D "OMP_NATIVES_DIR=$(HOME)/.omp/natives" \
			-D "OMP_DIR=$(OMP_DIR:/=)" \
			-D "OMP_BIN_DIR=$(OMP_BIN:/=)" \
			-D "CONFIG_FILE=$(CURDIR)/omp-demo.yml" \
		$(OMP) \
			--model "$(OMP_MODEL)" \
			--config "$(CURDIR)/omp-demo.yml" \
			--system-prompt "$(AGENT_DIR)/system-prompt.md" \
			--tools read,write,edit,grep,glob,todo \
			--no-skills --no-extensions --extension "$(AGENT_DIR)/sandbox-ext.mjs" \
			--no-rules --no-context-files \
			--no-lsp --no-title --no-judge --no-spotlight --offline

clean:
	rm -f slides.pdf
