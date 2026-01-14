# this Makefile builds all the projects in the workspace

# user-workspace-config.mk will only be included if it exists.  It is intended
# to permit user extension of the workspace make process
WORKSPACE_DIR ?= .
-include $(WORKSPACE_DIR)/user-workspace-config.mk

.PHONY: all bench-emulated
all:        bench-emulated

bench-emulated: 
	+make -C bench-emulated $(MAKECMDGOALS)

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
