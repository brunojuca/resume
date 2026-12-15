# First time:            make init      (copies the *.example.tex files to your own, git-ignored files;
#                        without them the build falls back to the examples)
# Build every language:  make
# One language:          make en   |   make pt
# Example PDFs:          make examples  (placeholder data -> examples/, committed for the README)
# Copy to website:       make publish WEBSITE=../website   (-> $(WEBSITE)/cv/resume-<lang>.pdf)
# Live rebuild:          make watch LANG_=en
# Clean:                 make clean
LANGS    := en pt
OUT      := build
WEBSITE  ?= ../website
LATEXMK  := latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=$(OUT)
PERSONAL := personal.tex $(foreach l,$(LANGS),content/$(l).tex)

all: $(LANGS)

$(LANGS):
	$(LATEXMK) resume-$@.tex

init:
	@for f in $(PERSONAL); do \
	  ex=$$(echo $$f | sed 's/\.tex$$/.example.tex/'); \
	  if [ -e $$f ]; then echo "keep   $$f (exists)"; \
	  else cp $$ex $$f; echo "create $$f"; fi; \
	done

examples:
	mkdir -p examples
	$(foreach l,$(LANGS),$(LATEXMK) -jobname=resume-$(l).example -usepretex='\def\resumeexamples{}' resume-$(l).tex && cp $(OUT)/resume-$(l).example.pdf examples/resume-$(l).pdf &&) true
	pdftoppm -r 150 -png -singlefile examples/resume-en.pdf examples/resume-en

publish: all
	mkdir -p $(WEBSITE)/cv
	$(foreach l,$(LANGS),cp $(OUT)/resume-$(l).pdf $(WEBSITE)/cv/resume-$(l).pdf &&) true

watch:
	$(LATEXMK) -pvc resume-$(or $(LANG_),en).tex

clean:
	rm -rf $(OUT)

.PHONY: all $(LANGS) init examples publish watch clean
