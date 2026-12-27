CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4916-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4916 demo
grafico:
	./bin/ara4916 grafico assets/grafico.svg
serve:
	./bin/ara4916 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4916 demo
	./bin/ara4916 grafico /tmp/ara4916-grafico.svg
	diff assets/grafico.svg /tmp/ara4916-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4916-bin
clean:
	rm -f bin/ara4916-bin
