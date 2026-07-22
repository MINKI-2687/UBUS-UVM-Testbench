class kk_scoreboard extends uvm_scoreboard;
  `uvm_component_utils_begin(kk_scoreboard)
    `uvm_field_int(num_writes, UVM_DEFAULT | UVM_DEC)
    `uvm_field_int(num_reads, UVM_DEFAULT | UVM_DEC)
  `uvm_component_utils_end

  uvm_analysis_imp #(kk_transfer, kk_scoreboard) item_collected_export;

  protected int num_writes = 0;
  protected int num_reads = 0;
  protected int unsigned m_mem_expected[int unsigned];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    item_collected_export = new("item_collected_export", this);
  endfunction

  virtual function void write(kk_transfer trans);
    memory_verify(trans);
  endfunction

  protected function void memory_verify(input kk_transfer trans);
    if (trans.read) begin
      num_reads++;  // READ 트랜잭션 1개 증가
      `uvm_info("SCOREBOARD", $sformatf("Received: addr=0x%0h, size=%0d, data=%0p, READ",
                                        trans.addr, trans.size, trans.data), UVM_LOW)
    end
    if (trans.write) begin
      num_writes++;  // WRITE 트랜잭션 1개 증가
      `uvm_info("SCOREBOARD", $sformatf("Received: addr=0x%0h, size=%0d, data=%0p, WRITE",
                                        trans.addr, trans.size, trans.data), UVM_LOW)
    end
    for (int i = 0; i < trans.size; i++) begin
      int unsigned addr = trans.addr + i;
      int unsigned data = trans.data[i];
      if (trans.read) begin
        if (m_mem_expected.exists(addr)) begin
          assert (m_mem_expected[addr] == data)
          else `uvm_error("SCOREBOARD", "Data mismatch!")
        end else begin
          m_mem_expected[addr] = data;
        end
      end
      if (trans.write) begin
        m_mem_expected[addr] = data;
      end
    end
  endfunction

  virtual function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCOREBOARD", $sformatf("Final Report: %0d writes, %0d reads", num_writes, num_reads),
              UVM_LOW)
  endfunction
endclass
