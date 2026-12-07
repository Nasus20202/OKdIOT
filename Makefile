PLANTUML ?= plantuml
SVG := $(patsubst diagramy/%.puml,diagramy/svg/%.svg,$(wildcard diagramy/*.puml)) \
       $(patsubst diagramy/%.dot,diagramy/svg/%.svg,$(wildcard diagramy/*.dot))

all: dokumentacja.pdf

diagramy/svg/%.svg: diagramy/%.puml diagramy/styl.iuml
	$(PLANTUML) -tsvg -o svg $<

diagramy/svg/%.svg: diagramy/%.dot
	@mkdir -p diagramy/svg
	dot -Tsvg $< -o $@

dokumentacja.pdf: dokumentacja.typ $(SVG)
	typst compile dokumentacja.typ

clean:
	rm -rf diagramy/svg dokumentacja.pdf

.PHONY: all clean
