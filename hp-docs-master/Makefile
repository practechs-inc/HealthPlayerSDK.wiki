SHELL = /bin/sh
RUBY = ruby
ZIP = zip

prefix=./html

PACKAGE = healthplayer-developpers-manual
VERSION = $(shell head -1 VERSION)

MARKDOWN = pandoc --toc -f markdown -t html -s --css=manual.css

SUBDIRS = server

MD_FILES = \
    hp-devel-env.md \
    hp-framework-summary.md \
    index.md \
    sdk-summary.md

HTML_FILES = \
    $(patsubst %.md,%.html,$(MD_FILES))

.SUFFIXES:
.SUFFIXES: .md .html

.PHONY:
.PHONY: all clean dist

all: $(HTML_FILES) all-subdirs remote-dirs

all-subdirs:
	for i in $(SUBDIRS); do \
	    (cd $$i && $(MAKE) all); \
	done

remote-dirs:
	cd ../hp-sdk && make install

%.html: %.md
	rm -f $@ $@.tmp
	$(MARKDOWN) $? > $@
	rm -f $@.tmp

clean: clean-subdirs clean-remote-dirs
	rm -f $(HTML_FILES) *.tmp

clean-subdirs:
	for i in $(SUBDIRS); do \
	    (cd $$i && $(MAKE) clean); \
	done

clean-remote-dirs:
	cd ../hp-sdk && make clean

$(prefix):
	mkdir -p $(prefix)

install: $(prefix)
	while read i; do \
	    if test -f $$i; then \
	        mkdir -p $(prefix)/`dirname $$i`; \
	        cp -p $$i $(prefix)/$$i; \
	    elif test -d $$i; then \
	        mkdir -p $(prefix)/$$i; \
	        cp -R $$i $(prefix)/`dirname $$i`; \
	    else \
	        echo "no such file or directory: $$i"; \
	    fi \
	done < DISTFILES

dist:
	rm -rf $(PACKAGE)-$(VERSION)
	mkdir $(PACKAGE)-$(VERSION)
	while read i; do \
	    if test -f $$i; then \
	        mkdir -p $(PACKAGE)-$(VERSION)/`dirname $$i`; \
	        cp -p $$i $(PACKAGE)-$(VERSION)/$$i; \
	    elif test -d $$i; then \
	        mkdir -p $(PACKAGE)-$(VERSION)/$$i; \
	        cp -R $$i $(PACKAGE)-$(VERSION)/`dirname $$i`; \
	    else \
	        echo "no such file or directory: $$i"; \
	    fi \
	done < DISTFILES
	$(ZIP) -9 -r $(PACKAGE)-$(VERSION).zip $(PACKAGE)-$(VERSION)
	rm -rf $(PACKAGE)-$(VERSION)

dist2: install
	rsync -zavHogt --delete -exclude=.git -e ssh html/ dev01root:/var/www/redmine/public/support/docs/

