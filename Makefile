# this Makefile builds all the projects in the workspace

# user-workspace-config.mk will only be included if it exists.  It is intended
# to permit user extension of the workspace make process
WORKSPACE_DIR ?= .
-include $(WORKSPACE_DIR)/user-workspace-config.mk

.PHONY: all data-recv data-send mbox-rcv mbox-send rtems-cpu-usage zlib-compress zlib-uncompress unit1 unit2 unit3
all:        data-recv data-send mbox-rcv mbox-send rtems-cpu-usage zlib-compress zlib-uncompress unit1 unit2 unit3

data-recv: 
	+make -C data-recv $(MAKECMDGOALS)

data-send: 
	+make -C data-send $(MAKECMDGOALS)

mbox-rcv: 
	+make -C mbox-rcv $(MAKECMDGOALS)

mbox-send: 
	+make -C mbox-send $(MAKECMDGOALS)

rtems-cpu-usage: 
	+make -C rtems-cpu-usage $(MAKECMDGOALS)

zlib-compress: 
	+make -C zlib-compress $(MAKECMDGOALS)

zlib-uncompress: 
	+make -C zlib-uncompress $(MAKECMDGOALS)

unit1: zlib-compress zlib-uncompress
	+make -C unit1 $(MAKECMDGOALS)

unit2: zlib-compress zlib-uncompress
	+make -C unit2 $(MAKECMDGOALS)

unit3: zlib-compress zlib-uncompress
	+make -C unit3 $(MAKECMDGOALS)

# propagate these targets through
.PHONY: install clean reallyclean
MAKECMDGOALS ?= install
ifneq (,$(filter-out install clean reallyclean,$(MAKECMDGOALS)))
	$(error Error: The only valid make goals at this level are: install clean reallyclean)
endif
ifneq (1,$(words $(MAKECMDGOALS)))
	$(error Error: Only one goal is permitted at this level.  Any one of: install clean reallyclean)
endif
install clean reallyclean: all
# Rules that must appear at the end of the makefile.
-include $(WORKSPACE_DIR)/user-workspace-config-suffix.mk
