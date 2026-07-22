class kk_slave_agt extends uvm_agent;
  `uvm_component_utils(kk_slave_agt)

  kk_slave_sqr sqr;
  kk_slave_drv drv;
  kk_slave_mon mon;
  
  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    sqr = kk_slave_sqr::type_id::create("sqr", this);
    drv = kk_slave_drv::type_id::create("drv", this);
    mon = kk_slave_mon::type_id::create("mon", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    drv.seq_item_port.connect(sqr.seq_item_export);
    mon.request_aport.connect(sqr.request_fifo.analysis_export);
  endfunction
endclass