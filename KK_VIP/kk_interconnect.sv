module kk_interconnect (
  kk_master_if m_if,
  kk_slave_if  s_if
);

  // Control Signals: Master -> Slave
  assign s_if.kk_addr  = m_if.kk_addr;
  assign s_if.kk_size  = m_if.kk_size;
  assign s_if.kk_read  = m_if.kk_read;
  assign s_if.kk_write = m_if.kk_write;
  assign s_if.kk_bip   = m_if.kk_bip;

  // Control Signals: Slave -> Master
  assign m_if.kk_wait  = s_if.kk_wait;
  assign m_if.kk_error = s_if.kk_error;

  // Data Bus Handling
  // Master writes (kk_write=1): Master -> Slave
  // Master reads  (kk_read=1):  Slave -> Master
  
  assign s_if.kk_data_in = m_if.kk_data_out;
  assign m_if.kk_data_in = s_if.kk_data_out;
endmodule
