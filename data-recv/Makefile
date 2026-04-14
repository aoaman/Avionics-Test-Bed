# =============================================================================
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================

# This makefile is invoked directly by OpenArbor using either install, all, clean,
# or reallyClean.  
#
# install - builds everything 
# all (default) - builds everything except the install /desk tree
# clean - deletes everything built by "all"
# reallyclean - deletes the entire output directory tree

# Suppress make(1) default behavior.
# As noted by https://lists.gnu.org/archive/html/bug-make/2023-10/msg00016.html, when 
# --no-builtin-variables --warn-undefined-variables is passed to GNU make(1), version 4.4, or 4.4.1, 
# GNU make generates a warning about GNUMAKEFLAGS being undefined.  So define it.
MAKEFLAGS += --no-builtin-rules --no-builtin-variables --warn-undefined-variables
GNUMAKEFLAGS ?=

# Directories to be built for install, all and clean.
BUILD_DIRS=output/powerpc-motorola-elf/diagnostic output/aarch64-elf/diagnostic output/x86_64-elf/diagnostic output/arm-eabi/diagnostic

# The first target in a makefile is the default target.
.DEFAULT_GOAL = all
MAKECMDGOALS ?= all

# NOTPARALLEL inhibits parallel builds of the BUILD_DIRS.  This is not
# ideal, but it makes parsing the output easier and retains the incremental
# display of results, that would be inhibited from e.g., make -Orecurse.
.NOTPARALLEL:
.PHONY : default all clean reallyClean install $(BUILD_DIRS)
all clean install : $(BUILD_DIRS)

# Delete everything in all build directories other than the Makefiles.
reallyClean:
	find $(BUILD_DIRS) -maxdepth 1 -mindepth 1 \! -name Makefile | xargs --no-run-if-empty rm -rf

$(BUILD_DIRS) :
	$(MAKE) --directory $@ $(MAKECMDGOALS)
