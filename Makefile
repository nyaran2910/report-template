TARGET := main
TMPDIR := tmp
REPORT_NAME ?= main.pdf
OUTPUT := $(REPORT_NAME)
LATEXMK := latexmk
FLAGS := -lualatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error -outdir=$(TMPDIR)

.PHONY: all watch clean

all:
	mkdir -p $(TMPDIR)
	$(LATEXMK) $(FLAGS) $(TARGET).tex
	cp $(TMPDIR)/$(TARGET).pdf "$(OUTPUT)"

watch:
	mkdir -p $(TMPDIR)
	$(LATEXMK) $(FLAGS) -pvc $(TARGET).tex

clean:
	$(LATEXMK) -outdir=$(TMPDIR) -c $(TARGET).tex
	rm -f "$(OUTPUT)"
