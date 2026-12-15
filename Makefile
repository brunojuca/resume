# First time:            make init      (copies the *.example.tex files to your own, git-ignored files;
#                        without them the build falls back to the examples)
# Build every language:  make
# One language:          make en   |   make pt
# Example PDFs:          make examples  (placeholder data -> examples/, committed for the README)
# Public (no phone):     make public    -> build/resume-<lang>.public.pdf
# Copy to website:       make publish WEBSITE=../website   (public versions -> $(WEBSITE)/cv/cv-<lang>.pdf)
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

public:
	$(foreach l,$(LANGS),$(LATEXMK) -jobname=resume-$(l).public -usepretex='\def\resumepublic{}' resume-$(l).tex &&) true

publish: public
	mkdir -p $(WEBSITE)/cv
	$(foreach l,$(LANGS),cp $(OUT)/resume-$(l).public.pdf $(WEBSITE)/cv/cv-$(l).pdf &&) true

watch:
	$(LATEXMK) -pvc resume-$(or $(LANG_),en).tex

clean:
	rm -rf $(OUT)

.PHONY: all $(LANGS) init examples public publish watch clean
