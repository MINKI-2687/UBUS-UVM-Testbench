module kk_tb_top;

  import uvm_pkg::*;
  import kk_test_pkg::*;

  kk_master_if m_if ();
  kk_slave_if  s_if ();

  kk_interconnect dut (
    .m_if(m_if),
    .s_if(s_if)
  );

  initial begin
    m_if.kk_clock = 0;
    s_if.kk_clock = 0;
    forever begin
      #5;
      m_if.kk_clock = ~m_if.kk_clock;
      s_if.kk_clock = ~s_if.kk_clock;
    end
  end

  initial begin
    $fsdbDumpfile("test.fsdb");
    $fsdbDumpvars(0, kk_tb_top);
  end

  initial begin
    uvm_config_db#(virtual kk_master_if)::set(null, "*.m_agt.*", "vif", m_if);
    uvm_config_db#(virtual kk_slave_if)::set(null, "*.s_agt.*", "vif", s_if);
    run_test();
  end
endmodule
