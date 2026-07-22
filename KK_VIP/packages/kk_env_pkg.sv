package kk_env_pkg;

  import uvm_pkg::*;
  import kk_stimulus_pkg::*;

  `include "kk_master_drv.sv"
  `include "kk_master_mon.sv"
  `include "kk_master_agt.sv"

  `include "kk_slave_drv.sv"
  `include "kk_slave_mon.sv"
  `include "kk_slave_agt.sv"

  `include "kk_scoreboard.sv"
  `include "kk_coverage.sv"
  `include "kk_env.sv"
  `include "kk_virtual_seq_env.sv"
endpackage
