#!/bin/bash

package_path="../../KK_VIP/packages"
PACKAGES="$package_path/kk_stimulus_pkg.sv $package_path/kk_env_pkg.sv $package_path/kk_test_pkg.sv"
master_path="../../master_vip"
slave_path="../../slave_vip"
TEST_NAME="kk_test_base"

## build file ##

cd build

## remove ##
\rm -rf csrc simv* *.log .fsdb

## compile ##
vcs -kdb -full64 -debug_access+all -sverilog -timescale=1ns/1ps -ntb_opts uvm-1.2 -top kk_tb_top +incdir+../../KK_VIP \
  +incdir+$master_path \
  +incdir+$slave_path \
  ../../KK_VIP/kk_master_if.sv \
  ../../KK_VIP/kk_slave_if.sv \
  ../../KK_VIP/kk_interconnect.sv \
  $PACKAGES \
  ../../KK_VIP/kk_tb_top.sv \
  -l compile.log

## simv ##
./simv +UVM_TESTNAME=$TEST_NAME +ntb_random_seed=$$RANDOM -l simulation.log +UVM_TR_RECORD +UVM_LOG_RECORD +UVM_VERDI_TRACE
