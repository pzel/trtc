
LIBDIR := lib/github.com/pzel/trtc
MLCOMP ?= polymlb
MLB_PATH := -mlb-path-var "SMLPKG $(shell pwd)/lib"

ifeq ($(MLCOMP), polymlb)
MLCOMP_FLAGS=-ann "ignoreFiles call-main.sml"
endif

C = $(MLCOMP) $(MLCOMP_FLAGS) $(MLB_PATH)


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
	@$(C) -output $@ $(LIBDIR)/chapter1.mlb

bin/chapter2: $(shell find $(LIBDIR)) bin
	@$(C) -output $@ $(LIBDIR)/chapter2.mlb

bin/chapter3: $(shell find $(LIBDIR)) bin
	@$(C) -output $@ $(LIBDIR)/chapter3.mlb

bin/chapter4: $(shell find $(LIBDIR)) bin
	@$(C) -output $@ $(LIBDIR)/chapter4.mlb

bin/test: $(shell find $(LIBDIR)) bin
	@$(C) -output $@ $(LIBDIR)/test/test.mlb

