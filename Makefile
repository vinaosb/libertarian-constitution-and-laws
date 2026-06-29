# Libertarian Legal Framework -- PDF Build System
#
# Targets:
#   en           Build complete English legal framework PDF
#   en-chapters  Build individual chapter PDFs (one per source file)
#   clean        Remove all generated files from build/en/
#   all          Same as en

PANDOC      ?= pandoc
XELATEX     ?= xelatex
TEMPLATE    ?= templates/legal-book.tex
CONFIG      ?= config/en.yaml
BIBLIOGRAPHY ?= references/en-references.bib
CSL         ?= assets/csl/legal.csl
BUILD_DIR   ?= build/en
OUTPUT      ?= $(BUILD_DIR)/complete-legal-framework.pdf

# Source files in legal document order
SOURCES = \
	en/national/constitution/00-full-constitution.md \
	en/national/constitution/01-foundations-and-rights.md \
	en/national/constitution/02-government-structure.md \
	en/national/constitution/03-collective-functions.md \
	en/national/constitution/04-economic-framework.md \
	en/national/constitution/05-criminal-justice.md \
	en/national/constitution/06-citizenship-emergency-secession.md \
	en/national/constitution/07-amendment-transition-supremacy.md \
	en/national/annexes/01-security-and-defense.md \
	en/national/annexes/02-governance-and-elections.md \
	en/national/annexes/03-territory-and-environment.md \
	en/national/statutes/01-constitutional-and-electoral.md \
	en/national/statutes/02-criminal-civil-procedural.md \
	en/national/statutes/03-commercial-and-business.md \
	en/national/statutes/04-financial-regulation.md \
	en/national/statutes/05-social-law.md \
	en/national/statutes/06-environmental-and-natural-resources.md \
	en/national/statutes/07-property-transport-admin.md \
	en/national/treaties/01-tier-essential.md \
	en/national/treaties/02-tier-important.md \
	en/national/treaties/03-tier-beneficial.md \
	en/national/regulations.md

.PHONY: all en en-chapters clean

all: en

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

en: $(BUILD_DIR) $(SOURCES)
	$(PANDOC) $(SOURCES) \
		--pdf-engine=$(XELATEX) \
		--template=$(TEMPLATE) \
		--metadata-file=$(CONFIG) \
		--bibliography=$(BIBLIOGRAPHY) \
		--csl=$(CSL) \
		-o $(OUTPUT)

en-chapters: $(BUILD_DIR)
	@for src in $(SOURCES); do \
		chapter=$$(basename "$$src" .md); \
		out="$(BUILD_DIR)/$$chapter.pdf"; \
		echo "Building $$out ..."; \
		$(PANDOC) "$$src" \
			--pdf-engine=$(XELATEX) \
			--template=$(TEMPLATE) \
			--metadata-file=$(CONFIG) \
			--bibliography=$(BIBLIOGRAPHY) \
			--csl=$(CSL) \
			-o "$$out"; \
	done

clean:
	rm -f $(BUILD_DIR)/*.pdf
	rm -f $(BUILD_DIR)/*.tex
	rm -f $(BUILD_DIR)/*.aux
	rm -f $(BUILD_DIR)/*.log
	rm -f $(BUILD_DIR)/*.out
	rm -f $(BUILD_DIR)/*.toc
	rm -f $(BUILD_DIR)/*.bbl
	rm -f $(BUILD_DIR)/*.blg
	rm -f $(BUILD_DIR)/*.fls
	rm -f $(BUILD_DIR)/*.fdb_latexmk
	rm -f $(BUILD_DIR)/*.synctex.gz
