PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
DATADIR ?= $(PREFIX)/share/dux-icons
GO ?= go
BIN := bin/dux-icons

.PHONY: build install link uninstall test lint clean

# DMS runs the `dux-icons` command when it is on PATH.
build:
	$(GO) build -o $(BIN) ./cmd/dux-icons

install: build
	install -d $(DESTDIR)$(BINDIR)
	install -m 755 $(BIN) $(DESTDIR)$(BINDIR)/dux-icons

link: build
	install -d $(BINDIR)
	ln -sfnr $(CURDIR)/$(BIN) $(BINDIR)/dux-icons

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/dux-icons
	rm -rf $(DESTDIR)$(DATADIR)/src $(DESTDIR)$(DATADIR)/scripts
	rm -f $(DESTDIR)$(DATADIR)/index.theme.in
	-rmdir $(DESTDIR)$(DATADIR)

test:
	$(GO) test . ./internal/... ./cmd/...

# Every check CI runs (.pre-commit-config.yaml), over the whole tree.
lint:
	@prek run --all-files || prek run --all-files

clean:
	rm -rf bin
