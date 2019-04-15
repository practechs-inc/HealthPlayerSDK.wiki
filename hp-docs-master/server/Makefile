SHELL = /bin/sh
RUBY = ruby

PANDOC = pandoc -f markdown -t html -s --css=server.css

ENABLE_PRIVATE = no
ifeq ($(ENABLE_PRIVATE),yes)
    PRIVATE_API_MD_FILES = \
    private-report.md \
    records.md \
    disclosures.md \
    narukara.md \
    message.md \
    dashboard.md \
    hometown.md
else
    PRIVATE_API_MD_FILES = 
endif

API_MD_FILES = \
    intro.md \
    type.md \
    auth.md \
    user.md \
    notify.md \
    data.md \
    blog.md \
    store.md \
    feed.md \
    device.md \
    update.md \
    gis.md \
    location.md \
    stat.md \
    crm.md \
    phr.md \
    $(PRIVATE_API_MD_FILES)

MD_FILES = \
    $(API_MD_FILES) \
    api_list.md

MD2_FILES = \
    $(patsubst %.md,%.md2,$(MD_FILES))

HTML_FILES = \
    $(patsubst %.md,%.html,$(MD_FILES)) \
    $(patsubst %.md,%-head.html,$(MD_FILES)) \
    $(patsubst %.md,%-frameset.html,$(MD_FILES))

STAMP_FILES = \
    $(patsubst %.md,%.stamp,$(MD_FILES))

.SUFFIXES:
.SUFFIXES: .md .md2 .stamp

.PHONY:
.PHONY: all clean

all: $(STAMP_FILES) toc.stamp

%.stamp: %.md2
	rm -f tmpfile
	$(PANDOC) --template=frameset.tmpl \
	    -Vheadfile=$(basename $@)-head.html \
	    -Vtocfile=toc.html \
	    -Vmainfile=$(basename $@).html \
	    $< > tmpfile
	$(RUBY) add_type_href.rb tmpfile > $(basename $@)-frameset.html
	$(PANDOC) --template=head.tmpl $< > tmpfile
	$(RUBY) add_type_href.rb tmpfile > $(basename $@)-head.html
	$(PANDOC) --template=main.tmpl $< > tmpfile
	$(RUBY) add_type_href.rb tmpfile > $(basename $@).html
	rm -f tmpfile
	touch $@

%.md2: %.md
	rm -f $@
	$(RUBY) add_a_name.rb $< > $@

type.stamp: type.md2
	$(PANDOC) --template=frameset.tmpl \
	    -Vheadfile=$(basename $@)-head.html \
	    -Vtocfile=toc.html \
	    -Vmainfile=$(basename $@).html \
	    $< > $(basename $@)-frameset.html
	$(PANDOC) --template=head.tmpl $< > $(basename $@)-head.html
	$(PANDOC) --template=main.tmpl $< > $(basename $@).html
	touch $@

type.md2: type.md
	rm -f $@
	$(RUBY) add_a_name.rb $? > $@

toc.stamp: toc.md
	rm -f tmpfile
	$(PANDOC) --template=toc.tmpl $? > tmpfile
	$(RUBY) add_href_target.rb tmpfile > $(basename $@).html
	rm -f tmpfile
	touch $@

toc.md: $(MD_FILES)
	rm -f $@
	$(RUBY) make_toc.rb $(API_MD_FILES) api_list.md > $@

api_list.md: $(API_MD_FILES)
	rm -f $@
	$(RUBY) make_api_list.rb $(API_MD_FILES) > $@

clean:
	rm -f $(HTML_FILES)
	rm -f $(MD2_FILES)
	rm -f $(STAMP_FILES)
	rm -f tmpfile tmpfile2
	rm -f api_list.md
	rm -f toc.md toc.html toc.stamp
