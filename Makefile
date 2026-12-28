.PHONY: all build en it en-light it-light light clean inject

TARGET := master.tex
CV_LANG ?= en
PDFLATEX ?= pdflatex
PDFLATEX_FLAGS := -interaction=nonstopmode -halt-on-error
GS ?= gs
LIGHT_DPI ?= 300
INJECT_INJECTION ?= false

ifeq ($(filter $(CV_LANG),en it),)
$(error Unsupported CV_LANG '$(CV_LANG)'; choose 'en' or 'it')
endif

all: build

build:
	$(PDFLATEX) $(PDFLATEX_FLAGS) "\def\cvlang{$(CV_LANG)}\input{$(TARGET)}"
	$(PDFLATEX) $(PDFLATEX_FLAGS) "\def\cvlang{$(CV_LANG)}\input{$(TARGET)}"

en:
	$(MAKE) CV_LANG=en build

it:
	$(MAKE) CV_LANG=it build

en-light:
	$(MAKE) CV_LANG=en light

it-light:
	$(MAKE) CV_LANG=it light

light: build
	$(GS) -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dNOPAUSE -dBATCH \
		-dPDFSETTINGS=/prepress -dDetectDuplicateImages=true -dCompressFonts=true \
		-dColorImageDownsampleType=/Bicubic -dColorImageResolution=$(LIGHT_DPI) \
		-dGrayImageDownsampleType=/Bicubic -dGrayImageResolution=$(LIGHT_DPI) \
		-dMonoImageDownsampleType=/Subsample -dMonoImageResolution=1200 -dJPEGQ=95 \
		-sOutputFile=master-light.pdf master.pdf
	mv master-light.pdf master.pdf

inject: build
ifeq ($(INJECT_INJECTION),true)
	@echo "Injecting prompt into PDF ($(CV_LANG))..."
	python3 inject.py $(TARGET).pdf --output=$(TARGET)-injected.pdf
	if [ -f "$(TARGET)-injected.pdf" ]; then mv $(TARGET)-injected.pdf $(TARGET).pdf; fi
else
	@echo "INJECT_INJECTION is false, skipping injection."
endif

clean:
	rm -f *.aux *.log *.out *.toc *.pdf *.fls *.fdb_latexmk *.ps *.gp
