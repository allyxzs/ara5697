CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5697-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5697 demo
grafico:
	./bin/ara5697 grafico assets/grafico.svg
serve:
	./bin/ara5697 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5697 demo
	./bin/ara5697 grafico /tmp/ara5697-grafico.svg
	diff assets/grafico.svg /tmp/ara5697-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5697-bin
clean:
	rm -f bin/ara5697-bin
