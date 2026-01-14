# =============================================================================
#
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================

PROJECT_DIR = ..
OUTPUT_DIR = .

# Suppress make(1) default behavior.
# As noted by https://lists.gnu.org/archive/html/bug-make/2023-10/msg00016.html, when 
# --no-builtin-variables --warn-undefined-variables is passed to GNU make(1), version 4.4, or 4.4.1, 
# GNU make generates a warning about GNUMAKEFLAGS being undefined.  So define it.
MAKEFLAGS += --no-builtin-rules --no-builtin-variables --warn-undefined-variables
GNUMAKEFLAGS ?=

PLATFORM_NAME = bench-emulated
PROJECT_NAME = bench-emulated
TARGET_ARCH = arm

# user-config.mk will only be included if it exists.  It is intended
# to permit user extension of the make process, e.g., defining
# PRE_LINK, POST_LINK, or adding more names to names.dat
-include $(PROJECT_DIR)/user-config.mk
include $(PROJECT_DIR)/project-config.mk

# Handling Registry Compiler Options.
# Syntax
#   Compiler "." GUI switch
# To allow users to "add" to an option use this pattern:
#	<option name> ?=
#   <option name> +=  xyz
# To allow users to override an option use this pattern:
#	<option name> ?=  xyz
# 653 Config Tool options: 
deos653Part ?= -p 1
FLAGS.deos_653_xml += $(deos653Part)

# Integration Tool options: 
kfslistfile ?= -k $*-itfiles/$*-kfsList.txt
forceFsOwnership ?= --forceFSOwnership
FLAGS.it += $(kfslistfile) $(forceFsOwnership)


all : platform-validation

# Rules that must appear at the end of the makefile.
include $(OA_SCRIPTS_DIR)/deos-platform-rules-suffix.mk
-include $(PROJECT_DIR)/user-config-suffix.mk
