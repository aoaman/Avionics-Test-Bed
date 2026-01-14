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
RAPITA_DIR = $(DDCI_DIR)/rvs-deos-integration

PROJECT_DIR.bench-emulated = $(WORKSPACE_DIR)/bench-emulated


OA_SCRIPTS_DIR = $(OPEN_ARBOR_UTILS_DIR)/openarbor-common

CROSS_COMPILER_VERSION_STRING = -11.2.0

PYTHON = $(PYTHON_DIR)/python3
