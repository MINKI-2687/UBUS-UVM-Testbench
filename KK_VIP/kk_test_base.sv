class kk_test_base extends uvm_test;
  `uvm_component_utils(kk_test_base)

  kk_env env;
  kk_virtual_seq virtual_seq;

  function new(string name = "kk_test_base", uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    env = kk_env::type_id::create("env", this);
  endfunction

  virtual function void start_of_simulation_phase(uvm_phase phase);
    super.start_of_simulation_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    uvm_root::get().print_topology();
    uvm_factory::get().print();
  endfunction

  virtual task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    virtual_seq = kk_virtual_seq::type_id::create("virtual_seq");
    virtual_seq.start(env.virtual_sqr);
    phase.drop_objection(this);
  endtask

  virtual function void report_phase(uvm_phase phase);
    string cov_report;
    super.report_phase(phase);
    `uvm_info("COVERAGE_REPORT", "--- Functional Coverage Report ---", UVM_LOW)
    cov_report = $sformatf("Coverage for env.coverage.cov_trans: %3.2f%%",
                           env.cov.cov_trans.get_inst_coverage());
    `uvm_info("COVERAGE_REPORT", cov_report, UVM_LOW)
    `uvm_info("COVERAGE_REPORT", "----------------------------------", UVM_LOW)
  endfunction
endclass
