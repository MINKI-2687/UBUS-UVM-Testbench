class kk_virtual_seq extends uvm_sequence;
  `uvm_object_utils(kk_virtual_seq)
  `uvm_declare_p_sequencer(kk_virtual_sqr)

  incr_read_byte_seq m_incr_read_seq;
  incr_write_byte_seq m_incr_write_seq;
  incr_read_write_read_seq m_incr_rwr_seq;
  read_modify_write_seq m_rmw_seq;
  kk_slave_seq s_slave_seq;
  kk_full_coverage_seq m_cov_seq;

  function new(string name = "kk_virtual_seq");
    super.new(name);
  endfunction

  virtual task body();
    m_cov_seq = kk_full_coverage_seq::type_id::create("m_cov_seq");
    if (!m_cov_seq.randomize()) `uvm_fatal("COV_SEQ", "Sequence randomization failed")
    m_incr_read_seq = incr_read_byte_seq::type_id::create("m_incr_read_seq");
    if (!m_incr_read_seq.randomize()) `uvm_fatal("READ", "Sequence randomization failed")
    m_incr_write_seq = incr_write_byte_seq::type_id::create("m_incr_write_seq");
    if (!m_incr_write_seq.randomize()) `uvm_fatal("WRITE", "Sequence randomization failed")
    m_incr_rwr_seq = incr_read_write_read_seq::type_id::create("m_incr_rwr_seq");
    if (!m_incr_rwr_seq.randomize()) `uvm_fatal("RWR_SEQ", "Sequence randomization failed")
    m_rmw_seq = read_modify_write_seq::type_id::create("m_rmw_seq");
    if (!m_rmw_seq.randomize()) `uvm_fatal("RMW_SEQ", "Sequence randomization failed")
    s_slave_seq = kk_slave_seq::type_id::create("s_slave_seq");

    fork
      s_slave_seq.start(p_sequencer.slave_sqr);
    join_none
    m_cov_seq.start(p_sequencer.master_sqr);
    m_incr_read_seq.start(p_sequencer.master_sqr);
    m_incr_write_seq.start(p_sequencer.master_sqr);
    m_incr_rwr_seq.start(p_sequencer.master_sqr);
    m_rmw_seq.start(p_sequencer.master_sqr);
  endtask
endclass
