.PHONY: build
build:
	typst c resume.typ

.PHONY: clean
clean:
	rm resume.pdf

.PHONY: watch
watch:
	xdg-open resume.pdf
	typst w resume.typ
	
