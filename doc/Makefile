# Compile le dossier en PDF : Markdown -> HTML (pandoc) -> PDF (WeasyPrint), mise en page dans style.css
# Prérequis : pandoc et weasyprint (pip install weasyprint)
PANDOC_OPTS = --standalone --toc --toc-depth=2 -V toc-title="Sommaire" --css=style.css --pdf-engine=weasyprint -V document-css=false -M lang=fr

dossier.pdf: dossier.md style.css part-ia.svg
	pandoc dossier.md -o $@ $(PANDOC_OPTS)

# schémas UML (sources Graphviz dans diagrammes/) : make -C doc diagrammes — nécessite Graphviz (dot)
diagrammes:
	for f in diagrammes/*.dot; do dot -Tsvg $$f -o $${f%.dot}.svg; done

# graphe en araignée « part IA / part humaine », généré depuis part-ia.json
part-ia.svg: part-ia.json outils/araignee.py
	python3 outils/araignee.py part-ia.json $@

# guide d'utilisation du dépôt modèle, à la racine : make -C doc documentation
documentation: ../documentation.pdf

../documentation.pdf: ../documentation.md style.css documentation.css exemples/part-ia-template.svg
	cd .. && pandoc documentation.md -o documentation.pdf --standalone --css=doc/style.css \
	  --css=doc/documentation.css --pdf-engine=weasyprint -V document-css=false -M lang=fr

exemples/part-ia-template.svg: exemples/part-ia-template.json outils/araignee.py
	python3 outils/araignee.py $< $@

# page de projet (GitHub Pages) : site/ + dernière version du dossier, assemblés dans build/site
site: dossier.pdf part-ia.svg
	rm -rf ../build/site && mkdir -p ../build/site
	cp -R ../site/. ../build/site/
	cp dossier.pdf part-ia.svg ../build/site/

# guide de reprise du socle commun : make -C doc socle
socle: socle/guide-socle.pdf

socle/guide-socle.pdf: socle/guide-socle.md socle/socle.css socle/schema-bdd.svg style.css
	cd socle && pandoc guide-socle.md -o guide-socle.pdf --standalone --css=../style.css --css=socle.css --no-highlight \
	  --pdf-engine=weasyprint -V document-css=false -M lang=fr

socle/schema-bdd.svg: socle/schema-bdd.dot
	dot -Tsvg $< -o $@

.PHONY: clean documentation site socle
clean:
	rm -f dossier.pdf part-ia.svg
