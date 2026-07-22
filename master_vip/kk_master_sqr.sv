class kk_master_sqr extends uvm_sequencer #(kk_transfer);
  `uvm_component_utils(kk_master_sqr)

  function new(string name = "kk_master_sqr", uvm_component parent = null);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_LOW);
  endfunction
endclass
