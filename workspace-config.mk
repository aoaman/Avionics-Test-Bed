# =============================================================================
#                         THIS FILE IS AUTO GENERATED.
#          ANY CHANGES TO THIS FILE MAY BE OVERWRITTEN WITHOUT NOTICE.
# =============================================================================

# DDCI_DIR is expected to be prefixed onto absolute paths, so setting
# it to the empty string effectively causes it to be the root
# directory, i.e., /.  For example:
#   ls $(DDCI_DIR)/desk/etc/
# results in the following when DDCI_DIR is empty:
#   ls /desk/etc
DDCI_DIR =
SCORE_DIR = $(DDCI_DIR)/SCORE
TRAC_DIR = $(DDCI_DIR)/TRAC
PYTHON_DIR = $(DDCI_DIR)/bin
GCC_DIR = $(DDCI_DIR)/usr/local/cross-compilers/gcc-11.2.0
GCC_RTEMS_DIR = $(DDCI_DIR)/rtems/tools
DESK_DIR = $(DDCI_DIR)/desk
OPEN_ARBOR_UTILS_DIR = $(DDCI_DIR)/OpenArbor
CDPROC_UTILS_DIR = $(DDCI_DIR)/desk/lib
RAPITA_DIR = $(DDCI_DIR)/rvs-deos-integration

PROJECT_DIR.data-send = $(WORKSPACE_DIR)/data-send
PROJECT_DIR.mbox-rcv = $(WORKSPACE_DIR)/mbox-rcv
PROJECT_DIR.data-recv = $(WORKSPACE_DIR)/data-recv
PROJECT_DIR.rtems-cpu-usage = $(WORKSPACE_DIR)/rtems-cpu-usage
PROJECT_DIR.unit1 = $(WORKSPACE_DIR)/unit1
PROJECT_DIR.unit2 = $(WORKSPACE_DIR)/unit2
PROJECT_DIR.unit3 = $(WORKSPACE_DIR)/unit3
PROJECT_DIR.zlib-compress = $(WORKSPACE_DIR)/zlib-compress
PROJECT_DIR.mbox-send = $(WORKSPACE_DIR)/mbox-send
PROJECT_DIR.zlib-uncompress = $(WORKSPACE_DIR)/zlib-uncompress


OA_SCRIPTS_DIR = $(OPEN_ARBOR_UTILS_DIR)/openarbor-common

CROSS_COMPILER_VERSION_STRING = -11.2.0

PYTHON = $(PYTHON_DIR)/python3
