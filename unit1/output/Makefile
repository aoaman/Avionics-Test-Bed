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

PLATFORM_NAME = unit1
PROJECT_NAME = unit1
TARGET_ARCH = aarch64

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
# Generate a boot image file
all : boot

# Execute bifdump
boot : bifdump


# Platform project Validate in place:
platreg-xml-to-update ?=
$(eval $(call COPY_CHANGED_FILES,$(platreg-xml-to-update),platreg-itfiles,all))

platreg-pia-xml-to-update ?=
$(eval $(call COPY_CHANGED_FILES,$(platreg-pia-xml-to-update),validated-xml.platreg,all))

platregd-xml-to-update ?=
$(eval $(call COPY_CHANGED_FILES,$(platregd-xml-to-update),platregd-itfiles,all))

platregd-pia-xml-to-update ?=
$(eval $(call COPY_CHANGED_FILES,$(platregd-pia-xml-to-update),validated-xml.platregd,all))

# 653 Config Tool options: 
FLAGS.deos_653_xml += 

# Integration Tool options: 
forceFsOwnership ?= --forceFSOwnership
FLAGS.it += $(forceFsOwnership)


# exported files
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/etc, $(PROJECT_DIR)/config/lwip.config))
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/etc, $(OUTPUT_DIR)/unit1.cd.xml))
CLEAN_FILES += $(INSTALL_PREFIX)

all : platform-validation

# Rules that must appear at the end of the makefile.
include $(CDPROC_MAKEFILE_DIR)/deos-platform-rules-suffix.mk
-include $(PROJECT_DIR)/user-config-suffix.mk
