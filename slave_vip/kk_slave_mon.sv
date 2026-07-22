class kk_slave_mon extends uvm_monitor;
  `uvm_component_utils(kk_slave_mon)

  kk_transfer req;
  virtual kk_slave_if vif;
  uvm_analysis_port #(kk_transfer) request_aport;
  uvm_analysis_port #(kk_transfer) item_collected_port;

  // State machine
  typedef enum {
    IDLE,
    DATA_PHASE
  } monitor_state_e;
  monitor_state_e current_state = IDLE;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    item_collected_port = new("item_collected_port", this);
    request_aport = new("request_aport", this);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual kk_slave_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.kk_clock);
      case (current_state)
        IDLE: begin
          if (vif.kk_read || vif.kk_write) begin
            `uvm_info("SLV_MON", "Transaction detected. Moving to DATA_PHASE", UVM_LOW)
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
            `uvm_info("SLV_MON",
                      $sformatf("=== Transaction detected: read=%0d, write=%0d, addr=0x%0h ===",
                                req.read, req.write, req.addr), UVM_LOW)
            request_aport.write(req);
            `uvm_info("SLV_MON", "Request published to sequencer", UVM_LOW)
            current_state = DATA_PHASE;
          end
        end  
        DATA_PHASE: begin
          if (vif.kk_wait == 0) begin
            static int data_beat_count = 0;
            if (data_beat_count < req.size) begin
              if (req.write) begin
                 req.data[data_beat_count] = vif.kk_data_in;
              end else begin
                 req.data[data_beat_count] = vif.kk_data_out;
              end
              `uvm_info("SLV_MON", $sformatf("Data beat %0d collected: data=0x%0h",
                                             data_beat_count, req.data[data_beat_count]), UVM_LOW)
              data_beat_count++;
            end
            if (data_beat_count == req.size) begin
              `uvm_info("SLV_MON", "Transaction complete. Moving to IDLE", UVM_LOW)
              item_collected_port.write(req); 
              data_beat_count = 0;
              current_state   = IDLE;
            end
          end  
        end  
      endcase  
    end 
  endtask
endclass
