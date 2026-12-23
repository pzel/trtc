
LIBDIR := lib/github.com/pzel/trtc
MLCOMP ?= polymlb
SMLPKG_PATH := -mlb-path-var "SMLPKG $(shell pwd)/lib"

ifeq ($(MLCOMP), polymlb)
MLCOMP_FLAGS=-ann "ignoreFiles call-main.sml"
POLY_PATH := -mlb-path-var "POLY \$$(SML_LIB)/basis/"
else
MLCOMP_FLAGS=-default-ann "allowRecordPunExps true"
POLY_PATH := -mlb-path-var "POLY \$$(SMLPKG)/github.com/pzel/polyml-fill/"
MAIN_MLB=$(LIBDIR)/call-main.mlb
endif

C = $(MLCOMP) $(MLCOMP_FLAGS) $(SMLPKG_PATH) $(POLY_PATH) -output

.PHONY: all
all:	 test bin/chapter1 bin/chapter2

.PHONY: clean
clean:
	-@rm -f bin/*


.PHONY: test
test: bin/test
	@if [ -n "$$t" ] ; then ./$< --filter "$$t"; \
	else ./$< ; fi

bin:
	mkdir -p $@

bin/chapter1: $(shell find $(LIBDIR)) bin
	@$(C) $@ $(LIBDIR)/chapter1.mlb

bin/chapter2: $(shell find $(LIBDIR)) bin
	@$(C)  $@ $(LIBDIR)/chapter2.mlb

bin/chapter3: $(shell find $(LIBDIR)) bin
	@$(C)  $@ $(LIBDIR)/chapter3.mlb

bin/chapter4: $(shell find $(LIBDIR)) bin
	@$(C)  $@ $(LIBDIR)/chapter4.mlb

bin/test: $(shell find $(LIBDIR)) bin
	@$(C)  $@ $(LIBDIR)/test/test.mlb

