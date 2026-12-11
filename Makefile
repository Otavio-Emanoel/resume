TECTONIC := tectonic

PDFS := \
	pdf/resume-en/Otavio_Porto_Resume_General.pdf \
	pdf/resume-en/backend/Otavio_Porto_Resume_Backend.pdf \
	pdf/resume-en/fullstack/Otavio_Porto_Resume_FullStack.pdf \
	pdf/resume-en/mobile/Otavio_Porto_Resume_Mobile.pdf \
	pdf/resume-pt/Otavio_Porto_Curriculo_Geral.pdf \
	pdf/resume-pt/backend/Otavio_Porto_Curriculo_Backend.pdf \
	pdf/resume-pt/fullstack/Otavio_Porto_Curriculo_FullStack.pdf \
	pdf/resume-pt/estagio-jr/Otavio_Porto_Curriculo_Estagio_Jr.pdf

.PHONY: all check clean

all: $(PDFS)

define compile_resume
	@mkdir -p $(dir $@)
	$(TECTONIC) $< --outdir $(dir $@)
	@mv -f $(dir $@)$(basename $(notdir $<)).pdf $@
endef

pdf/resume-en/Otavio_Porto_Resume_General.pdf: resume-en/resume.tex
	$(compile_resume)

pdf/resume-en/backend/Otavio_Porto_Resume_Backend.pdf: resume-en/backend/resume.tex
	$(compile_resume)

pdf/resume-en/fullstack/Otavio_Porto_Resume_FullStack.pdf: resume-en/fullstack/resume.tex
	$(compile_resume)

pdf/resume-en/mobile/Otavio_Porto_Resume_Mobile.pdf: resume-en/mobile/resume.tex
	$(compile_resume)

pdf/resume-pt/Otavio_Porto_Curriculo_Geral.pdf: resume-pt/curriculo.tex
	$(compile_resume)

pdf/resume-pt/backend/Otavio_Porto_Curriculo_Backend.pdf: resume-pt/backend/curriculo.tex
	$(compile_resume)

pdf/resume-pt/fullstack/Otavio_Porto_Curriculo_FullStack.pdf: resume-pt/fullstack/curriculo.tex
	$(compile_resume)

pdf/resume-pt/estagio-jr/Otavio_Porto_Curriculo_Estagio_Jr.pdf: resume-pt/estagio-jr/curriculo.tex
	$(compile_resume)

check: all
	@set -e; \
	for f in $(PDFS); do \
		pages=$$(pdfinfo "$$f" | awk '/^Pages:/ {print $$2}'); \
		size=$$(pdfinfo "$$f" | awk -F': +' '/^Page size:/ {print $$2}'); \
		echo "$$f -> Pages: $$pages | $$size"; \
		if [ "$$pages" != "1" ]; then \
			echo "ERROR: $$f has $$pages pages (expected 1)"; \
			exit 1; \
		fi; \
	done

clean:
	find . -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' -o -name '*.fls' -o -name '*.fdb_latexmk' -o -name '*.synctex.gz' -o -name '*.toc' -o -name '*.xdv' \) -delete
