# =============================================================================
#
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================

# The project public make(1) targets.
.PHONY: all code boot install
all : code
install : all

# The pathname of the current makefile.  MAKEFILE_LIST must be sampled before including
# any other makefile, and the assignment must be immediate (i.e., :=).
project-config-makefile := $(word $(words $(MAKEFILE_LIST)),$(MAKEFILE_LIST))

INSTALL_PREFIX = $(PROJECT_DIR)/output/desk
# The path to workspace dir must be a relative path.  Our default value is: $(PROJECT_DIR)/..
# Specifying an absolute path can cause problems with building registries
# It is strongly recommended that the value of WORKSPACE_DIR not be changed.
WORKSPACE_DIR?=$(PROJECT_DIR)/..
include $(WORKSPACE_DIR)/workspace-config.mk
CDPROC_MAKEFILE_DIR ?= $(DESK_DIR)/lib/cdproc
include $(OA_SCRIPTS_DIR)/deos-executable-rules.mk
include $(CDPROC_MAKEFILE_DIR)/deos-it-rules.mk




# compile
VPATH += $(PROJECT_DIR)
VPATH += $(PROJECT_DIR)/code
VPATH += $(PROJECT_DIR)/config


# user customizable source code variables:
# directories for file extension: .CPP
PROJECT.CPP-files ?=
code.CPP-files ?=
config.CPP-files ?=

# directories for file extension: .cxx
PROJECT.cxx-files ?=
code.cxx-files ?=
config.cxx-files ?=

# directories for file extension: .cpp
PROJECT.cpp-files ?=
code.cpp-files ?=
config.cpp-files ?=

# directories for file extension: .c++
PROJECT.c++-files ?=
code.c++-files ?=
config.c++-files ?=

# directories for file extension: .C
PROJECT.C-files ?=
code.C-files ?=
config.C-files ?=

# directories for file extension: .symbols-list
PROJECT.symbols-list-files ?=
code.symbols-list-files ?=
config.symbols-list-files ?=

# directories for file extension: .cp
PROJECT.cp-files ?=
code.cp-files ?=
config.cp-files ?=

# directories for file extension: .cc
PROJECT.cc-files ?=
code.cc-files ?=
config.cc-files ?=

# directories for file extension: .pd.xml
PROJECT.pd.xml-files ?=
code.pd.xml-files ?=
config.pd.xml-files ?=

#Source code variables
code.cpp-files = data-recv.cpp
config.config-files = mailbox-transport.config
config.pd.xml-files = data-recv.pd.xml

# Selective building of files:
PROJECT__$(TARGET_ARCH).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_ARCH).cpp-files)
PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files)
PROJECT__$(TARGET_ARCH)_$(VARIANT).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_ARCH)_$(VARIANT).cpp-files)
PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
PROJECT__$(TARGET_SUB_ARCH).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_SUB_ARCH).cpp-files)
PROJECT__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
PROJECT__$(VARIANT).cpp-files?=
PROJECT.cpp-files += $(PROJECT__$(VARIANT).cpp-files)

PROJECT__$(TARGET_ARCH).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_ARCH).pd.xml-files)
PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files)
PROJECT__$(TARGET_ARCH)_$(VARIANT).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_ARCH)_$(VARIANT).pd.xml-files)
PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
PROJECT__$(TARGET_SUB_ARCH).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_SUB_ARCH).pd.xml-files)
PROJECT__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
PROJECT__$(VARIANT).pd.xml-files?=
PROJECT.pd.xml-files += $(PROJECT__$(VARIANT).pd.xml-files)

code__$(TARGET_ARCH).cpp-files?=
code.cpp-files += $(code__$(TARGET_ARCH).cpp-files)
code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files?=
code.cpp-files += $(code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files)
code__$(TARGET_ARCH)_$(VARIANT).cpp-files?=
code.cpp-files += $(code__$(TARGET_ARCH)_$(VARIANT).cpp-files)
code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
code.cpp-files += $(code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
code__$(TARGET_SUB_ARCH).cpp-files?=
code.cpp-files += $(code__$(TARGET_SUB_ARCH).cpp-files)
code__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
code.cpp-files += $(code__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
code__$(VARIANT).cpp-files?=
code.cpp-files += $(code__$(VARIANT).cpp-files)

code__$(TARGET_ARCH).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_ARCH).pd.xml-files)
code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files)
code__$(TARGET_ARCH)_$(VARIANT).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_ARCH)_$(VARIANT).pd.xml-files)
code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
code__$(TARGET_SUB_ARCH).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_SUB_ARCH).pd.xml-files)
code__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
code.pd.xml-files += $(code__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
code__$(VARIANT).pd.xml-files?=
code.pd.xml-files += $(code__$(VARIANT).pd.xml-files)

config__$(TARGET_ARCH).cpp-files?=
config.cpp-files += $(config__$(TARGET_ARCH).cpp-files)
config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files?=
config.cpp-files += $(config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).cpp-files)
config__$(TARGET_ARCH)_$(VARIANT).cpp-files?=
config.cpp-files += $(config__$(TARGET_ARCH)_$(VARIANT).cpp-files)
config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
config.cpp-files += $(config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
config__$(TARGET_SUB_ARCH).cpp-files?=
config.cpp-files += $(config__$(TARGET_SUB_ARCH).cpp-files)
config__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files?=
config.cpp-files += $(config__$(TARGET_SUB_ARCH)_$(VARIANT).cpp-files)
config__$(VARIANT).cpp-files?=
config.cpp-files += $(config__$(VARIANT).cpp-files)

config__$(TARGET_ARCH).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_ARCH).pd.xml-files)
config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH).pd.xml-files)
config__$(TARGET_ARCH)_$(VARIANT).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_ARCH)_$(VARIANT).pd.xml-files)
config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_ARCH)_$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
config__$(TARGET_SUB_ARCH).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_SUB_ARCH).pd.xml-files)
config__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files?=
config.pd.xml-files += $(config__$(TARGET_SUB_ARCH)_$(VARIANT).pd.xml-files)
config__$(VARIANT).pd.xml-files?=
config.pd.xml-files += $(config__$(VARIANT).pd.xml-files)


# Project directory/child hierarchy variables
PROJECT.cpp-files += $(code.cpp-files)
PROJECT.cpp-files += $(config.cpp-files)

PROJECT.pd.xml-files += $(code.pd.xml-files)
PROJECT.pd.xml-files += $(config.pd.xml-files)

PROJECT.symbols-list-files += $(code.symbols-list-files)
PROJECT.symbols-list-files += $(config.symbols-list-files)

# Object file variables

# All the .o files that come from cpp files
code.cpp-files.o = $(code.cpp-files:.cpp=.o)
config.cpp-files.o = $(config.cpp-files:.cpp=.o)
PROJECT.cpp-files.o = $(notdir $(PROJECT.cpp-files:.cpp=.o))
CLEAN_FILES += $(PROJECT.cpp-files.o)
DEPEND_FILES += $(PROJECT.cpp-files.o:.o=.d)

#pd_xml validation
xml.pd.cck-files = $(addprefix validated-xml/, $(notdir $(PROJECT.pd.xml-files:.pd.xml=.pd.xml.cck)))
CLEAN_FILES +=  $(xml.pd.cck-files)
#MAKE_PARENT_WHEN_NECESSARY +=  $(xml.pd.cck-files)
CLEAN_FILES += validated-xml
code: $(xml.pd.cck-files)


