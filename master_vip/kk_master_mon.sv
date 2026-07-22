class kk_master_mon extends uvm_monitor;
  `uvm_component_utils(kk_master_mon)

  virtual kk_master_if vif;
  kk_transfer req;

  uvm_analysis_port #(kk_transfer) item_collected_port;

  typedef enum {
    IDLE,
    ADDR_PHASE,
    DATA_PHASE,
    COMPLETE
  } monitor_state_e;
  monitor_state_e current_state = IDLE;
  int data_beat_count = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    item_collected_port = new("item_collected_port", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    if (!uvm_config_db#(virtual kk_master_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "No virtual interface specified for this monitor instance")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    forever begin
      @(posedge vif.kk_clock);
      if (vif.kk_read || vif.kk_write) begin
        req = kk_transfer::type_id::create("req");
        req.addr = vif.kk_addr;
        case (vif.kk_size)
          2'b00: req.size = 1;
          2'b01: req.size = 2;
          2'b10: req.size = 4;
          2'b11: req.size = 8;
        endcase
        req.read  = vif.kk_read;
        req.write = vif.kk_write;
        req.data  = new[req.size];
        `uvm_info("MSTR_MON", $sformatf("Transaction start: addr=0x%0h, size=%0d, read=%0d, write=%0d", req.addr,
                                        req.size, req.read, req.write), UVM_LOW)
        @(posedge vif.kk_clock);
        `uvm_info("MSTR_MON", $sformatf("Starting data collection"), UVM_LOW)
        for (int i = 0; i < req.size; i++) begin
          if (req.write) begin
             req.data[i] = vif.kk_data_out;
          end else begin
             req.data[i] = vif.kk_data_in;
          end
          `uvm_info("MSTR_MON", $sformatf("Beat %0d: data=0x%0h", i, req.data[i]), UVM_LOW)
          @(posedge vif.kk_clock);
        end
        `uvm_info("MSTR_MON", "Data collection completed", UVM_LOW)
        `uvm_info("MSTR_MON", $sformatf("Transaction completed: addr=0x%0h, data=%0p", req.addr, req.data), UVM_LOW)
        item_collected_port.write(req);
      end
    end
  endtask
endclass
