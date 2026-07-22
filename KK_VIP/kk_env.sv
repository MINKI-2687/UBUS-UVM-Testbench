class kk_env extends uvm_env;
  `uvm_component_utils(kk_env)

  kk_master_agt m_agt;
  kk_slave_agt  s_agt;
  kk_scoreboard scb;
  kk_virtual_sqr virtual_sqr;
  kk_coverage cov;

  function new(string name = "kk_env", uvm_component parent = null);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    m_agt = kk_master_agt::type_id::create("m_agt", this);
    s_agt = kk_slave_agt::type_id::create("s_agt", this);
    scb   = kk_scoreboard::type_id::create("scb", this);
    virtual_sqr = kk_virtual_sqr::type_id::create("virtual_sqr", this);
    cov = kk_coverage::type_id::create("cov", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    m_agt.mon.item_collected_port.connect(scb.item_collected_export);

    // Connect Virtual Sequencer
    virtual_sqr.master_sqr = m_agt.sqr;
    virtual_sqr.slave_sqr  = s_agt.sqr;

    // Connect Coverage
    m_agt.mon.item_collected_port.connect(cov.analysis_export);
    s_agt.mon.item_collected_port.connect(cov.analysis_export);
  endfunction
endclass
