class kk_slave_seq extends uvm_sequence #(kk_transfer);
  `uvm_object_utils(kk_slave_seq)
  `uvm_declare_p_sequencer(kk_slave_sqr)

  kk_transfer  req;
  kk_transfer  rsp;

  int unsigned m_mem[int unsigned];

  function new(string name = "kk_slave_seq");
    super.new(name);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    req = kk_transfer::type_id::create("req");
    rsp = kk_transfer::type_id::create("rsp");
  endfunction

  virtual task body();
    forever begin
      p_sequencer.request_fifo.get(req);
      rsp = kk_transfer::type_id::create("rsp");
      rsp.addr = req.addr;
      rsp.size = req.size;
      rsp.read = req.read;
      rsp.write = req.write;
      rsp.data = new[req.size];
      rsp.error = 0;

      for (int i = 0; i < req.size; i++) begin
        if (req.write) begin
          m_mem[req.addr+i] = req.data[i];
          rsp.data[i] = m_mem[req.addr+i];
        end
        if (req.read) begin
          for (int i = 0; i < req.size; i++) begin
            if (!m_mem.exists(req.addr + i)) begin
              m_mem[req.addr+i] = $urandom_range(8'h10, 8'hFF);
            end
            rsp.data[i] = m_mem[req.addr+i];
          end
        end
      end
      if (req.read) begin
        `uvm_info("SLV_SEQ", $sformatf("MEMORY_READ: Addr=0x%0h, Size=%0d | Data=%0p", rsp.addr,
                                       rsp.size, rsp.data), UVM_LOW)
      end
      start_item(rsp);
      finish_item(rsp);
      get_response(rsp);
      if (rsp.write) begin
        for (int i = 0; i < rsp.size; i++) begin
          m_mem[rsp.addr+i] = rsp.data[i];
        end
        `uvm_info("SLV_SEQ", $sformatf("MEMORY_UPDATE (Write): Addr=0x%0h Data=%0p", rsp.addr,
                                       rsp.data), UVM_LOW)
      end
    end
  endtask
endclass
