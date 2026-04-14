# =============================================================================
#
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================

PROJECT_DIR = ../../..

# Suppress make(1) default behavior.
# As noted by https://lists.gnu.org/archive/html/bug-make/2023-10/msg00016.html, when 
# --no-builtin-variables --warn-undefined-variables is passed to GNU make(1), version 4.4, or 4.4.1, 
# GNU make generates a warning about GNUMAKEFLAGS being undefined.  So define it.
MAKEFLAGS += --no-builtin-rules --no-builtin-variables --warn-undefined-variables
GNUMAKEFLAGS ?=

PROJECT_NAME = data-send
BSP_DIRECTORY = $(DESK_DIR)/arm/lib/gcc-11.2.0
TARGET_ARCH = arm
TARGET_SUB_ARCH = 
VARIANT = diagnostic
OUTPUT_DIR = .
CROSS_COMPILER_TARGET = arm-eabi

# user-config.mk will only be included if it exists.  It is intended
# to permit user extension of the make process, e.g., defining
# PRE_LINK, POST_LINK, or adding more names to names.dat
-include $(PROJECT_DIR)/user-config.mk
include $(PROJECT_DIR)/project-config.mk

# link
LINK_DEOS = $(DESK_DIR)/bin/link_deos
BINARY=$(OUTPUT_DIR)/$(PROJECT_NAME).exe
CLEAN_FILES += $(BINARY) $(BINARY).dbg $(OUTPUT_DIR)/$(PROJECT_NAME).map
$(BINARY): $(PROJECT.cpp-files.o)
$(BINARY).dbg: $(PROJECT.cpp-files.o)
code : $(BINARY)

#elfchk
$(BINARY:$(suffix $(BINARY))=.elfchk) : $(BINARY)
CLEAN_FILES += $(BINARY:$(suffix $(BINARY))=.elfchk)

# Perform elfchk after building
FLAGS.elfchk += 
all: $(BINARY:$(suffix $(BINARY))=.elfchk)

# Compile Options for: CPP
gccCppCompileDebug ?= -gdwarf-2
gccCppCompileThumb ?= 
gccCppCompileRestrictit ?= -mrestrict-it
gccCppCompileNounalignedaccess ?= -mno-unaligned-access
gccCppCompilePipes ?= 
gccCppCompilePositionIndependent ?= -fPIC
gccCppCompileNoRtti ?= -fno-rtti
gccCppCompileNoExceptions ?= -fno-exceptions
gccCppCompileNoThreadsafeStatics ?= -fno-threadsafe-statics
gccCppCompileNoUseCxaAtexit ?= -fno-use-cxa-atexit
gccCppCompileNoJumpTables ?= 
gccCppCompileNobuiltin ?= -fno-builtin
gccCppCompileNopsabi ?= -Wno-psabi
gccCppCompileGeneralRegsOnly ?= 
gccCppCompileArchitecture ?= -mabi=aapcs-linux -march=armv7ve -mfloat-abi=hard -mfpu=vfpv3
gccCppCompileOptimization ?= -O0
gccCppCompileNostdinc ?= -nostdinc
gccCppCompileDirectories ?= -I$(DESK_DIR)/arm/include -I$(DESK_DIR)/include
gccCppCompileDefinedMacros ?= -DDIAGNOSTIC
FLAGS.cpp += $(gccCppCompileDebug) $(gccCppCompileThumb) $(gccCppCompileRestrictit) $(gccCppCompileNounalignedaccess) $(gccCppCompilePipes) $(gccCppCompilePositionIndependent) $(gccCppCompileNoRtti) $(gccCppCompileNoExceptions) $(gccCppCompileNoThreadsafeStatics) $(gccCppCompileNoUseCxaAtexit) $(gccCppCompileNoJumpTables) $(gccCppCompileNobuiltin) $(gccCppCompileNopsabi) $(gccCppCompileGeneralRegsOnly) $(gccCppCompileArchitecture) $(gccCppCompileOptimization) $(gccCppCompileNostdinc) $(gccCppCompileDirectories) $(gccCppCompileDefinedMacros)

# Compile Options for: pd_xml
FLAGS.it += 

# Executable project Validate in place:
xml-to-update ?=
xml-to-update += $(PROJECT_DIR)/config/data-send.pd.xml
$(eval $(call COPY_CHANGED_FILES,$(xml-to-update),$(OUTPUT_DIR)/validated-xml,all))
# Executable project Validate in place:
pia-xml-to-update ?=
$(eval $(call COPY_CHANGED_FILES,$(pia-xml-to-update),$(OUTPUT_DIR)/validated-xml,all))

# Link Options for: CPP
gccCppLinkDirectories ?= -L$(DESK_DIR)/arm/appbin
gccCppLinkSecretRpathLink ?= -rpath-link $(DESK_DIR)/arm/appbin
gccCppLinkLibraries ?= -l kernel -l video -l sal -l mtl -l ansi
gccCppLinkNostdlib ?= -nostdlib
gccCppLinkMapFilename ?= -Map $(OUTPUT_DIR)/$(PROJECT_NAME).map
gccCppLinkSecretShared ?= -shared
gccCppLinkTextSegment ?= -Ttext-segment=0x04000000
gccCppLinkPicExe ?= 
FLAGS.ld += $(gccCppLinkSecretRpathLink) $(gccCppLinkNostdlib) $(gccCppLinkMapFilename) $(gccCppLinkSecretShared) $(gccCppLinkTextSegment) $(gccCppLinkPicExe)
FLAGS.ldlibs += $(gccCppLinkDirectories) $(gccCppLinkLibraries)


# exported files
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/arm/appbin/dbg, $(BINARY)))
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/arm/appbin/dbg, $(OUTPUT_DIR)/data-send.exe.dbg))
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/etc, $(PROJECT_DIR)/output/data-send.cd.xml))
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/etc, $(PROJECT_DIR)/config/data-send.pd.xml))
$(eval $(call INSTALL_FILES, $(INSTALL_PREFIX)/etc, $(PROJECT_DIR)/config/mailbox-transport.config))
CLEAN_FILES += $(INSTALL_PREFIX)

# Rules that must appear at the end of the makefile.
include $(OA_SCRIPTS_DIR)/deos-executable-rules-suffix.mk
-include $(PROJECT_DIR)/user-config-suffix.mk
