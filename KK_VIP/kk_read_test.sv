class kk_read_test extends kk_test_base;
  `uvm_component_utils(kk_read_test)

  function new(string name = "kk_read_test", uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    uvm_config_db#(uvm_object_wrapper)::set(this, "env.m_agt.sqr.run_phase", "default_sequence",
                                            kk_master_read_word_seq::type_id::get());
    uvm_config_db#(uvm_object_wrapper)::set(this, "env.s_agt.sqr.run_phase", "default_sequence",
                                            kk_slave_seq::type_id::get());
  endfunction
endclass
