class kk_master_read_word_seq extends uvm_sequence #(kk_transfer);
  `uvm_object_utils(kk_master_read_word_seq)

  rand bit [15:0] start_addr;
  bit transmit_del;
  rand bit [7:0] r_data[];

  constraint size3 {r_data.size() inside {1, 2, 4, 8};}
  
  function new(string name = "kk_master_read_word_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_do_with(req,
                 { 
                   req.addr  == start_addr; 
                   req.write == 0;
                   req.read  == 1;
                   req.data.size() == req.size;
                   r_data.size() == req.size;
                   req.error == 0;
                   transmit_del == 0;
                 })
    `uvm_info("MSTR_SEQ", $sformatf("READ : addr=0x%0h, size=%0d, data=%p", req.addr, req.size,
                                    req.data), UVM_LOW)
    get_response(rsp);
  endtask
endclass

