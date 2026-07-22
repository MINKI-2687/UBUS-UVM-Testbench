class kk_master_write_word_seq extends uvm_sequence #(kk_transfer);
  `uvm_object_utils(kk_master_write_word_seq)

  rand bit [15:0] start_addr;
  rand bit [7:0] w_data[];

  constraint size2 {w_data.size() inside {1, 2, 4, 8};}

  function new(string name = "kk_master_write_word_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_do_with(req,
                 {
        req.addr == start_addr;
        req.write == 1;
        req.read == 0;
        req.data.size() == req.size;
        w_data.size() == req.size;
        foreach (req.data[i]) req.data[i] == w_data[i];
        req.error == 0;})
    `uvm_info("MSTR_SEQ", $sformatf("WRITE : addr=0x%0d, size=%0d, data=%0p %0d %0h %0h", req.addr, req.size, req.data, w_data.size, req.data[0], w_data[0]),UVM_LOW)
    get_response(rsp);
  endtask
endclass
