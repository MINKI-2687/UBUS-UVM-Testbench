# Makefile for VCS UVM Simulation

# ------------------------------------------------------------------------------
# Variables
# ------------------------------------------------------------------------------
# Directories
PROJ_ROOT    = ../..
VIP_DIR      = $(PROJ_ROOT)/KK_VIP
MASTER_DIR   = $(PROJ_ROOT)/master_vip
SLAVE_DIR    = $(PROJ_ROOT)/slave_vip
PKG_DIR      = $(VIP_DIR)/packages
BUILD_DIR    = build

# Source Files
PACKAGES     = $(PKG_DIR)/kk_stimulus_pkg.sv \
               $(PKG_DIR)/kk_env_pkg.sv \
               $(PKG_DIR)/kk_test_pkg.sv

INTERFACE    = $(VIP_DIR)/kk_master_if.sv \
               $(VIP_DIR)/kk_slave_if.sv \
               $(VIP_DIR)/kk_interconnect.sv
TOP_MODULE   = $(VIP_DIR)/kk_tb_top.sv

# Include Directories
INCDIRS      = +incdir+$(VIP_DIR) \
               +incdir+$(MASTER_DIR) \
               +incdir+$(SLAVE_DIR)

# Simulation Options
TEST_NAME    ?= kk_test_base
SEED         ?= $(shell date +%s)
VERBOSITY    ?= UVM_LOW

# VCS Options
VCS_OPTS     = -kdb -full64 -debug_access+all -sverilog \
               -timescale=1ns/1ps \
               -ntb_opts uvm-1.2 \
			   -top kk_tb_top \
               -l compile.log

# SIMV Options
SIMV_OPTS    = +UVM_TESTNAME=$(TEST_NAME) \
               +ntb_random_seed=$(SEED) \
               +UVM_VERBOSITY=$(VERBOSITY) \
               -l simulation.log \
               +UVM_TR_RECORD +UVM_LOG_RECORD +UVM_VERDI_TRACE

# ------------------------------------------------------------------------------
# Targets
# ------------------------------------------------------------------------------
.PHONY: all comp run wave clean help

all: comp run

# Compilation
comp:
	@mkdir -p $(BUILD_DIR)
	cd $(BUILD_DIR) && vcs $(VCS_OPTS) $(INCDIRS) $(INTERFACE) $(PACKAGES) $(TOP_MODULE)

# Simulation
run:
	cd $(BUILD_DIR) && ./simv $(SIMV_OPTS)

# Waveform (Verdi)
wave:
	cd $(BUILD_DIR) && verdi -ssf test.fsdb &

# Clean
clean:
	rm -rf $(BUILD_DIR)/csrc $(BUILD_DIR)/simv* $(BUILD_DIR)/*.log $(BUILD_DIR)/*.fsdb $(BUILD_DIR)/ucli.key $(BUILD_DIR)/vc_hdrs.h

# Help
help:
	@echo "Usage: make [target] [TEST_NAME=test_name] [SEED=seed]"
	@echo ""
	@echo "Targets:"
	@echo "  all       : Compile and run simulation (default)"
	@echo "  comp      : Compile the design and testbench"
	@echo "  run       : Run the simulation"
	@echo "  wave      : Open waveform in Verdi"
	@echo "  clean     : Remove generated files"
	@echo ""
	@echo "Variables:"
	@echo "  TEST_NAME : Name of the UVM test (default: kk_test_base)"
	@echo "  SEED      : Random seed (default: current timestamp)"

