CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4521-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4521 demo
grafico:
	./bin/ara4521 grafico assets/grafico.svg
serve:
	./bin/ara4521 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4521 demo
	./bin/ara4521 grafico /tmp/ara4521-grafico.svg
	diff assets/grafico.svg /tmp/ara4521-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4521-bin
clean:
	rm -f bin/ara4521-bin
