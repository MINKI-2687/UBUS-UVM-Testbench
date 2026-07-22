class kk_master_agt extends uvm_agent;
  `uvm_component_utils(kk_master_agt)

  kk_master_sqr sqr;
  kk_master_drv drv;
  kk_master_mon mon;

  function new(string name = "kk_master_agt", uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    sqr = kk_master_sqr::type_id::create("sqr", this);
    drv = kk_master_drv::type_id::create("drv", this);
    mon = kk_master_mon::type_id::create("mon", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction
endclass

