class kk_slave_drv extends uvm_driver #(kk_transfer);
  `uvm_component_utils(kk_slave_drv)

  virtual kk_slave_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH)
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual kk_slave_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    vif.slave_cb.kk_wait  <= 1;
    vif.slave_cb.kk_data_out  <= 'z;
    vif.slave_cb.kk_error <= 'z;
    forever begin
      kk_transfer rsp;
      `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
      seq_item_port.get_next_item(rsp);  
      @(vif.slave_cb);
      if (rsp.read) begin
        drive_read_response(rsp);  
      end else if (rsp.write) begin
        drive_write_response(rsp);  
      end
      seq_item_port.item_done(rsp);
      if (rsp.write) begin
        `uvm_info("SLV_DRV", $sformatf("WRITE Responded addr=%0h", rsp.addr), UVM_LOW)
      end
    end
  endtask

  virtual protected task drive_read_response(kk_transfer rsp);
    `uvm_info("SLV_DRV", "Processing READ transaction", UVM_LOW)
    for (int i = 0; i < rsp.size; i++) begin
      vif.slave_cb.kk_wait  <= 0;  
      vif.slave_cb.kk_data_out  <= rsp.data[i];
      vif.slave_cb.kk_error <= rsp.error;
      `uvm_info("SLV_DRV", $sformatf("READ beat %0d: driving data=0x%0h", i, rsp.data[i]), UVM_LOW)
      @(vif.slave_cb);
    end
    vif.slave_cb.kk_wait  <= 1;
    vif.slave_cb.kk_error <= 'z;
    vif.slave_cb.kk_data_out  <= 'z;
  endtask

  virtual protected task drive_write_response(kk_transfer rsp);
    `uvm_info("SLV_DRV", "Processing WRITE transaction", UVM_LOW)

    for (int i = 0; i < rsp.size; i++) begin
      vif.slave_cb.kk_wait  <= 0;  
      vif.slave_cb.kk_error <= rsp.error;
      @(vif.slave_cb);
      rsp.data[i] = vif.slave_cb.kk_data_in;
      `uvm_info("SLV_DRV", $sformatf("WRITE beat %0d: Captured data=0x%0h", i, rsp.data[i]),
                UVM_LOW)
    end
    vif.slave_cb.kk_wait  <= 1;
    vif.slave_cb.kk_error <= 'z;
  endtask
endclass