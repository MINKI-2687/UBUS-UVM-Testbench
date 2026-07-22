class kk_virtual_seq_env extends kk_env;
  `uvm_component_utils(kk_virtual_seq_env)

  kk_virtual_sqr virtual_sqr;

  function new(string name = "kk_virtual_seq_env", uvm_component parent = null);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    virtual_sqr = kk_virtual_sqr::type_id::create("virtual_sqr", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info(get_type_name(), "Connecting virtual sequencer handles...", UVM_LOW)
    // 1. "끊어진 연결"을 이어줍니다.
    //    가상 시퀀서의 핸들(plugs)에 실제 시퀀서(sockets)를 연결합니다.
    virtual_sqr.master_sqr = this.m_agt.sqr;  // m_agt는 부모(kk_env)로부터 상속받음
    virtual_sqr.slave_sqr  = this.s_agt.sqr;  // s_agt는 부모(kk_env)로부터 상속받음
  endfunction
endclass
