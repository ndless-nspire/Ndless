# Check for submodules
ifneq ($(MAKECMDGOALS),dist-only)
ifneq ($(words $(wildcard ndless-sdk/thirdparty/nspire-io/Makefile) \
               $(wildcard ndless-sdk/thirdparty/zlib/configure) \
               $(wildcard ndless-sdk/tools/luna/Makefile) \
               $(wildcard ndless-sdk/thirdparty/freetype2/Makefile)),4)
        $(error Run `git submodule init' and `git submodule update' to checkout the submodules)
endif
endif


SUBDIRS = ndless-sdk ndless
SAMPLES ?= ndless-sdk/samples/*/*.tns

all: $(patsubst %, build-%, $(SUBDIRS))
clean: $(patsubst %, clean-%, $(SUBDIRS))

build-ndless: build-ndless-sdk

.PHONY: all clean dist dist-only

build-%: %
	$(MAKE) -C $<

clean-%: %
	$(MAKE) -C $< clean

dist: all
	$(MAKE) dist-only

dist-only:
	rm -rf dist
	mkdir -p dist/ndless/samples
	mkdir -p dist/ndless/persistent
	cp Mozilla-Public-License-v1.1.html README.md dist/ndless/
	cp ndless/calcbin/* dist/ndless/
	mv dist/ndless/persistent_*.tns dist/ndless/persistent/
	rm dist/ndless/downgradefix_3.9*.tns dist/ndless/ndless_installer_3.9.0_classic.tns
	cp $(SAMPLES) dist/ndless/samples/
	rm -f dist/ndless/samples/freetype_demo.tns
	cd dist/ndless && 7z a ../ndless.zip .
