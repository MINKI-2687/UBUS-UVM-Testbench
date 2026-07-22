class kk_slave_sqr extends uvm_sequencer #(kk_transfer);
  `uvm_component_utils(kk_slave_sqr)

  uvm_tlm_analysis_fifo #(kk_transfer) request_fifo;

  function new(string name = "kk_slave_sqr", uvm_component parent = null);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_LOW);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    request_fifo = new("request_fifo", this);
  endfunction
endclass
