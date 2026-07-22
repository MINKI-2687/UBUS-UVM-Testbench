class kk_virtual_sqr extends uvm_sequencer;
  `uvm_component_utils(kk_virtual_sqr)

  kk_master_sqr master_sqr;
  kk_slave_sqr  slave_sqr;

  function new(string name = "kk_virtual_sqr", uvm_component parent = null);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_LOW);
  endfunction
endclass
