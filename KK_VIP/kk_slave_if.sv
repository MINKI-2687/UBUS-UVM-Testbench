interface kk_slave_if ();
  logic        kk_clock;
  logic        kk_reset;
  logic [15:0] kk_addr;
  logic [ 1:0] kk_size;
  logic        kk_read;
  logic        kk_write;
  logic        kk_bip;
  logic [ 7:0] kk_data_in;  // Data from interconnect (Master -> Slave)
  logic [ 7:0] kk_data_out; // Data to interconnect (Slave -> Master)
  logic        kk_wait;
  logic        kk_error;

  clocking slave_cb @(posedge kk_clock);
    output kk_wait, kk_error, kk_data_out;
    input  kk_addr, kk_size, kk_read, kk_write, kk_bip, kk_data_in;
  endclocking
endinterface
