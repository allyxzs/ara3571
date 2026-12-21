CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3571-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3571 demo
grafico:
	./bin/ara3571 grafico assets/grafico.svg
serve:
	./bin/ara3571 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3571 demo
	./bin/ara3571 grafico /tmp/ara3571-grafico.svg
	diff assets/grafico.svg /tmp/ara3571-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3571-bin
clean:
	rm -f bin/ara3571-bin
