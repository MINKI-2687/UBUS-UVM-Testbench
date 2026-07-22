package kk_stimulus_pkg;

  import uvm_pkg::*;

  `include "kk_transfer.sv"
  `include "kk_master_sqr.sv"
  `include "kk_master_write_word_seq.sv"
  `include "kk_master_read_word_seq.sv"

  `include "kk_slave_sqr.sv"
  `include "kk_slave_seq.sv"

  `include "kk_virtual_sqr.sv"
  `include "kk_base_seq.sv"
  `include "incr_read_byte_seq.sv"
  `include "incr_write_byte_seq.sv"
  `include "incr_read_write_read_seq.sv"
  `include "read_modify_write_seq.sv"
  `include "kk_full_coverage_seq.sv"
  `include "kk_virtual_seq.sv"
endpackage
