# =============================================================================
#
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================
# The pathname of the current makefile.  MAKEFILE_LIST must be sampled before including
# any other makefile, and the assignment must be immediate (i.e., :=).
project-config-makefile := $(word $(words $(MAKEFILE_LIST)),$(MAKEFILE_LIST))
project-config-makefile-dir := $(patsubst %/,%,$(dir $(project-config-makefile)))


#----------------------------------------
PROJECT_DIR ?= $(project-config-makefile-dir)
OUTPUT_DIR ?= .
CDPROC_MAKEFILE_DIR ?= $(DESK_DIR)/lib/cdproc

# Suppress make(1) default behavior.
# As noted by https://lists.gnu.org/archive/html/bug-make/2023-10/msg00016.html, when 
# --no-builtin-variables --warn-undefined-variables is passed to GNU make(1), version 4.4, or 4.4.1, 
# GNU make generates a warning about GNUMAKEFLAGS being undefined.  So define it.
MAKEFLAGS += --no-builtin-rules --no-builtin-variables --warn-undefined-variables
GNUMAKEFLAGS ?=

PLATFORM_NAME = unit2
PROJECT_NAME ?= TODO:Must fix: What_to_do_with_project_name
TARGET_ARCH = aarch64

# user-config.mk will only be included if it exists.  It is intended
# to permit user extension of the make process, e.g., defining
# PRE_LINK, POST_LINK, or adding more names to names.dat
-include $(PROJECT_DIR)/user-config.mk
#----------------------------------------


# The project public make(1) targets.
.PHONY: all code boot install
all : code
install : all

# The workspace-config.mk file, if present, is intended for cross project configuration data.
# If WORKSPACE_DIR is not defined look in the parent directory of the current makefile.
ifdef WORKSPACE_DIR
workspace-config.mk = $(WORKSPACE_DIR)/workspace-config.mk
else
workspace-config.mk = $(wildcard $(project-config-makefile-dir)/../workspace-config.mk)
endif
ifneq (,$(workspace-config.mk))
# WORKSPACE_DIR is defined only if there is a workspace-config.mk.
# $patsubst is required because $(dir ...) leaves a trailing "/", which causes 
# pathnames to have "//", causing make rules to have mismatching filenames.
WORKSPACE_DIR ?= $(patsubst %/,%,$(dir $(workspace-config.mk)))
include $(workspace-config.mk)
endif
DESK_DIR ?= /desk
INSTALL_PREFIX ?= desk/platform/$(PLATFORM_NAME)
OA_SCRIPTS_DIR ?= /OpenArbor/openarbor-common

include $(CDPROC_MAKEFILE_DIR)/deos-platform-rules.mk
include $(OA_SCRIPTS_DIR)/debugger-rules.mk


# boot image
FLAGS.hypstart ?=
hypstart.dkfs: $(DESK_DIR)/platform/zcu102-aarch64/etc/basecon.hyp pia-content.hyp HYPSTART_loadlist.txt
	$(quietMessage)
	$(QUIET)hypstart $(addprefix @,$(filter %.hyp %_loadlist.txt,$^)) -hypFile=$@ $(FLAGS.hypstart) > $@.cck
CLEAN_FILES += hypstart.dkfs hypstart.dkfs.cck hypstart.dkfs.launch

# QEMU makeboot does not accept the block, gap, and offset parameters.
pia-content.makeboot : pia-content.hyp
	$(quietMessage)
	$(QUIET)sed -E -e '/^-memBlockNumPages|^-memGapNumPages|^-memOffsetNumPages/d' $< >$@
CLEAN_FILES += pia-content.makeboot

# The bifdump target is a public interface.
.PHONY: bifdump
bifdump : bifdump/deosBoot/bifd.htm
bifdump/deosBoot/bifd.htm: composite.darc
	rm -rf $(dir $@)
	mkdir -p $(dir $@)
	bifdump -biFile=composite.darc -target=$(TARGET_ARCH) -dest=$(dir $@)
CLEAN_FILES += bifdump/deosBoot

boot : hypstart.dkfs
boot : composite.darc

# Deos653 support
# No deos653File element.
# deosname files
names.dat : platreg-itfiles/platreg-names.dat
names.dat : platregd-itfiles/platregd-names.dat

# ioiConfig support
include $(CDPROC_MAKEFILE_DIR)/deos-ioi-rules.mk

# istConfig support
# No ist files detected in this project

# KFS support
include $(CDPROC_MAKEFILE_DIR)/deos-kfs-rules.mk
# There may be multiple KFSes.  This project builds a single "composite archive" which has one
# "LFS" (the legacy, hypstart) and 0 or more MFSes.
composite.darc : hypstart.dkfs
CLEAN_FILES += composite.darc

# LFS: HYPSTART
HYPSTART_kernelFile_SWITCHES += -kernelFile=1.can,$(PROJECT_DIR.zlib-compress)/output/desk/etc/1.can
HYPSTART_kernelFile_SWITCHES += -kernelFile=1.in,$(PROJECT_DIR.zlib-compress)/output/desk/etc/1.in
HYPSTART_kernelFile_SWITCHES += -kernelFile=2.can,$(PROJECT_DIR.zlib-compress)/output/desk/etc/2.can
HYPSTART_kernelFile_SWITCHES += -kernelFile=2.in,$(PROJECT_DIR.zlib-compress)/output/desk/etc/2.in
HYPSTART_kernelFile_SWITCHES += -kernelFile=3.can,$(PROJECT_DIR.zlib-compress)/output/desk/etc/3.can
HYPSTART_kernelFile_SWITCHES += -kernelFile=3.in,$(PROJECT_DIR.zlib-compress)/output/desk/etc/3.in
HYPSTART_kernelFile_SWITCHES += -kernelFile=4.can,$(PROJECT_DIR.zlib-compress)/output/desk/etc/4.can
HYPSTART_kernelFile_SWITCHES += -kernelFile=4.in,$(PROJECT_DIR.zlib-compress)/output/desk/etc/4.in
HYPSTART_kernelFile_SWITCHES += -kernelFile=config.vfile.bcfg,vfile/config.vfile.bcfg
HYPSTART_kernelFile_SWITCHES += -kernelFile=ftpserv.exe,$(DESK_DIR)/aarch64/appbin/ftpserv.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=gdbserver.exe,$(DESK_DIR)/aarch64/appbin/gdbserver.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=libansi-core.so,$(DESK_DIR)/aarch64/appbin/libansi-core.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libansi.so,$(DESK_DIR)/aarch64/appbin/libansi.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libcffs.so,$(DESK_DIR)/aarch64/appbin/libcffs.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libdebuggerkernelsupport.so,$(DESK_DIR)/aarch64/appbin/libdebuggerkernelsupport.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libdeos-zlib.so,$(DESK_DIR)/aarch64/appbin/libdeos-zlib.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libdeosname.so,$(DESK_DIR)/aarch64/appbin/libdeosname.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libgcc-so.so,$(DESK_DIR)/aarch64/appbin/libgcc-so.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libkernel.so,$(DESK_DIR)/aarch64/appbin/dbg/libkernel.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libkfs.so,$(DESK_DIR)/aarch64/appbin/libkfs.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libpal-ext.so,$(DESK_DIR)/aarch64/appbin/libpal-ext.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libpal.so,$(DESK_DIR)/platform/zcu102-aarch64/appbin/libpal.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libtime.so,$(DESK_DIR)/aarch64/appbin/libtime.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libvfile-prl.so,$(DESK_DIR)/aarch64/appbin/libvfile-prl.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libvfile-support.so,$(DESK_DIR)/aarch64/appbin/libvfile-support.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libvfile.so,$(DESK_DIR)/aarch64/appbin/libvfile.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=libxilinx-gem.so,$(DESK_DIR)/aarch64/appbin/libxilinx-gem.so
HYPSTART_kernelFile_SWITCHES += -kernelFile=lwip.config,$(WORKSPACE_DIR)/unit2/config/lwip.config
HYPSTART_kernelFile_SWITCHES += -kernelFile=lwip.exe,$(DESK_DIR)/aarch64/appbin/dbg/lwip.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=names.dat,names.dat
HYPSTART_kernelFile_SWITCHES += -kernelFile=platreg.bin,platreg-itfiles/platreg.bin
HYPSTART_kernelFile_SWITCHES += -kernelFile=platregd.bin,platregd-itfiles/platregd.bin
HYPSTART_kernelFile_SWITCHES += -kernelFile=sm.exe,$(DESK_DIR)/aarch64/appbin/sm.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=standard-apps.config,$(DESK_DIR)/etc/standard-apps.config
HYPSTART_kernelFile_SWITCHES += -kernelFile=sysvstrm.config,$(DESK_DIR)/etc/sysvstrm.config
HYPSTART_kernelFile_SWITCHES += -kernelFile=sysvstrm.exe,$(DESK_DIR)/aarch64/appbin/sysvstrm.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=zlib-compress.exe,$(PROJECT_DIR.zlib-compress)/output/desk/aarch64/appbin/dbg/zlib-compress.exe
HYPSTART_kernelFile_SWITCHES += -kernelFile=zlib-uncompress.exe,$(PROJECT_DIR.zlib-uncompress)/output/desk/aarch64/appbin/dbg/zlib-uncompress.exe

# loadlist for HYPSTART
$(eval $(call make-file-from-list-rule,HYPSTART_loadlist.txt,$$(HYPSTART_kernelFile_SWITCHES),$(project-config-makefile) $(workspace-config.mk)))
# Create HYPSTART_KFS_FILES and HYPSTART_WORKSTATION_FILES variables based on HYPSTART_kernelFile_SWITCHES.
$(eval $(call DEFINE_FILES_VARS,HYPSTART))
$(eval $(call CHECK_ARCH_OF_EXES,$(HYPSTART_WORKSTATION_FILES)))
$(eval $(call MAKE_RELATIVE_PATH_RULES,HYPSTART))
integration-checks/loadlist-kfs-exe-names : HYPSTART_loadlist.txt
integration-checks/loadlist-host-exe-names : HYPSTART_loadlist.txt
# [_loadlist.txt_depends] Use the loadlist.txt file as a proxy for all the files it contains, i.e., it depends on each constituent file.
HYPSTART_loadlist.txt : $(HYPSTART_WORKSTATION_FILES)
all : HYPSTART_loadlist.txt
loadlist-absolute-paths.txt : HYPSTART_loadlist.txt
all : loadlist-absolute-paths.txt
CLEAN_FILES += HYPSTART_loadlist.txt HYPSTART.dkfs bifdump/HYPSTART

# Platform Integration Check - Load List Items
platform-validation : $(DESK_DIR)/aarch64/appbin/dbg/libkernel.so
platform-validation : $(DESK_DIR)/aarch64/appbin/dbg/lwip.exe
platform-validation : $(DESK_DIR)/aarch64/appbin/ftpserv.exe
platform-validation : $(DESK_DIR)/aarch64/appbin/gdbserver.exe
platform-validation : $(DESK_DIR)/aarch64/appbin/libansi-core.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libansi.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libcffs.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libdebuggerkernelsupport.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libdeos-zlib.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libdeosname.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libgcc-so.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libkfs.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libpal-ext.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libtime.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libvfile-prl.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libvfile-support.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libvfile.so
platform-validation : $(DESK_DIR)/aarch64/appbin/libxilinx-gem.so
platform-validation : $(DESK_DIR)/aarch64/appbin/sm.exe
platform-validation : $(DESK_DIR)/aarch64/appbin/sysvstrm.exe
platform-validation : $(DESK_DIR)/etc/standard-apps.config
platform-validation : $(DESK_DIR)/etc/sysvstrm.config
platform-validation : $(DESK_DIR)/platform/zcu102-aarch64/appbin/libpal.so
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/aarch64/appbin/dbg/zlib-compress.exe
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/1.can
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/1.in
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/2.can
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/2.in
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/3.can
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/3.in
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/4.can
platform-validation : $(PROJECT_DIR.zlib-compress)/output/desk/etc/4.in
platform-validation : $(PROJECT_DIR.zlib-uncompress)/output/desk/aarch64/appbin/dbg/zlib-uncompress.exe
platform-validation : $(WORKSPACE_DIR)/unit2/config/lwip.config
platform-validation : names.dat
platform-validation : platreg-itfiles/platreg.bin
platform-validation : platregd-itfiles/platregd.bin
platform-validation : vfile/config.vfile.bcfg

# Define how to create the platform's MFS files, including how to create their loadlists.
include $(PROJECT_DIR)/mfs-config.mk

# Platform Project Registries

# PIA files: platreg
PIA_FILES.platreg ?=
PIA_FILES.platreg += $(DESK_DIR)/etc/boot-archive.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/etc/deos-flash.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/etc/deos-ram.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/etc/deos-time.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/etc/lwip.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/etc/vfile.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/platform/zcu102-aarch64/etc/basecon-resources.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/platform/zcu102-aarch64/etc/basecon.pia.xml
PIA_FILES.platreg += $(DESK_DIR)/platform/zus/etc/xilinx-gem.pia.xml

# Registry: platreg
FILES.platreg ?=
FILES.platreg += platreg.pi.xml
FILES.platreg += $(DESK_DIR)/aarch64/etc/libansi.fp.xml
FILES.platreg += $(DESK_DIR)/aarch64/etc/libgcc-so.fp.xml
FILES.platreg += $(DESK_DIR)/aarch64/etc/libtime-release.fp.xml
FILES.platreg += $(DESK_DIR)/aarch64/etc/libvfile.fp.xml
FILES.platreg += $(DESK_DIR)/etc/dbg/deos-kernel.fp.xml
FILES.platreg += $(DESK_DIR)/etc/gdb-server.pd.xml
FILES.platreg += $(DESK_DIR)/etc/kfs.fp.xml
FILES.platreg += $(DESK_DIR)/etc/libdeos-zlib.fp.xml
FILES.platreg += $(DESK_DIR)/etc/lwip-network.pd.xml
FILES.platreg += $(DESK_DIR)/etc/memory-object-based-video-channel.fp.xml
FILES.platreg += $(DESK_DIR)/etc/standard-apps.fp.xml
FILES.platreg += $(DESK_DIR)/platform/zus/etc/xilinx-gem3.fp.xml
FILES.platreg += $(PROJECT_DIR.zlib-compress)/output/desk/etc/zlib-compress.pd.xml
FILES.platreg += $(PROJECT_DIR.zlib-uncompress)/output/desk/etc/zlib-uncompress.pd.xml
FILES.platreg += vfile/libvfile-usage.fp.xml
DEPENDENCIES.platreg ?=
DEPENDENCIES.platreg += $(project-config-makefile)
$(eval $(call makereg,platreg,$(FILES.platreg),$(DEPENDENCIES.platreg),$(PIA_FILES.platreg)))

# PIA files: platregd
PIA_FILES.platregd ?=
PIA_FILES.platregd += $(DESK_DIR)/etc/boot-archive.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/etc/deos-flash.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/etc/deos-ram.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/etc/deos-time.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/etc/lwip.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/etc/vfile.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/platform/zcu102-aarch64/etc/basecon-resources.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/platform/zcu102-aarch64/etc/basecon.pia.xml
PIA_FILES.platregd += $(DESK_DIR)/platform/zus/etc/xilinx-gem.pia.xml

# Registry: platregd
FILES.platregd ?=
FILES.platregd += platregd.pi.xml
FILES.platregd += $(DESK_DIR)/aarch64/etc/libansi.fp.xml
FILES.platregd += $(DESK_DIR)/aarch64/etc/libgcc-so.fp.xml
FILES.platregd += $(DESK_DIR)/aarch64/etc/libtime-release.fp.xml
FILES.platregd += $(DESK_DIR)/aarch64/etc/libvfile.fp.xml
FILES.platregd += $(DESK_DIR)/etc/dbg/deos-kernel.fp.xml
FILES.platregd += $(DESK_DIR)/etc/deos-kernel-download-mode.fp.xml
FILES.platregd += $(DESK_DIR)/etc/kfs.fp.xml
FILES.platregd += $(DESK_DIR)/etc/lwip-network.pd.xml
FILES.platregd += $(DESK_DIR)/etc/memory-object-based-video-channel.fp.xml
FILES.platregd += $(DESK_DIR)/etc/standard-apps-download-mode.fp.xml
FILES.platregd += $(DESK_DIR)/etc/standard-apps.fp.xml
FILES.platregd += $(DESK_DIR)/platform/zus/etc/xilinx-gem3.fp.xml
FILES.platregd += vfile/libvfile-usage.fp.xml
DEPENDENCIES.platregd ?=
DEPENDENCIES.platregd += $(project-config-makefile)
$(eval $(call makereg,platregd,$(FILES.platregd),$(DEPENDENCIES.platregd),$(PIA_FILES.platregd)))

# pciConfig support
# No pciFile elements present

# vfileConfig support
include $(CDPROC_MAKEFILE_DIR)/deos-platform-vfile-rules.mk
VFILES ?=
VFILES += $(DESK_DIR)/etc/cffs.vfile.xml
VFILES += $(DESK_DIR)/etc/config.vfile.xml
VFILES += $(DESK_DIR)/etc/kfs.vfile.xml
VFILES += $(DESK_DIR)/etc/vfile-support.vfile.xml
$(eval $(call MAKE_VFILE_CONFIG,$(VFILES)))

# dvmsConfig support
# No dvmsFile elements present

# exported files
$(eval $(call INSTALL_FILES, desk/platform/$(PLATFORM_NAME)/etc, names.dat))
$(eval $(call INSTALL_FILES, desk/platform/$(PLATFORM_NAME)/etc, platreg-itfiles/platreg.bin))
$(eval $(call INSTALL_FILES, desk/platform/$(PLATFORM_NAME)/etc, platregd-itfiles/platregd.bin))
$(eval $(call INSTALL_FILES, desk/platform/$(PLATFORM_NAME)/etc, vfile/config.vfile.bcfg))

all : platform-validation

# Rules that must appear at the end of the makefile.  See cdproc-user-guide.htm#WORKSPACE_DIR.
ifndef WORKSPACE_DIR
include $(CDPROC_MAKEFILE_DIR)/deos-platform-rules-suffix.mk
-include $(PROJECT_DIR)/user-config-suffix.mk
endif # WORKSPACE_DIR
