class kk_master_drv extends uvm_driver #(kk_transfer);
  `uvm_component_utils(kk_master_drv)

  virtual kk_master_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    if (!uvm_config_db#(virtual kk_master_if)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NOVIF", "No virtual interface specified for this driver instance")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
    forever begin
      kk_transfer tr;
      @ (vif.master_cb);
      vif.master_cb.kk_write <= 0;
      vif.master_cb.kk_read <= 0;
      vif.master_cb.kk_addr <= 'z;
      vif.master_cb.kk_size <= 'z;
      vif.master_cb.kk_data_out <= 'z;
      vif.master_cb.kk_bip <= 'z;

      seq_item_port.get_next_item(tr);
      drive_transfer(tr);
      seq_item_port.item_done(tr);
    end
  endtask

  virtual task drive_transfer(kk_transfer tr);
    @(vif.master_cb);
    vif.master_cb.kk_addr <= tr.addr;
    vif.master_cb.kk_write <= tr.write;
    vif.master_cb.kk_read <= tr.read;
    vif.master_cb.kk_size  <= (tr.size == 1) ? 2'b00 : 
                    (tr.size == 2) ? 2'b01 : 
                    (tr.size == 4) ? 2'b10 : 
                    (tr.size == 8) ? 2'b11 : 2'b00;
    @(vif.master_cb);
    vif.master_cb.kk_size  <= 'z;
    vif.master_cb.kk_addr  <= 'z;
    vif.master_cb.kk_write <= 0;
    vif.master_cb.kk_read  <= 0;
    if (tr.write) begin
      for (int i = 0; i < tr.size; i++) begin
        vif.master_cb.kk_bip  <= (i == tr.size - 1) ? 0 : 1;
        vif.master_cb.kk_data_out <= tr.data[i];
        @(vif.master_cb);
      end
      vif.master_cb.kk_data_out <= 'z;
      vif.master_cb.kk_bip  <= 'z;
    end else if (tr.read) begin
      for (int i = 0; i < tr.size; i++) begin
        vif.master_cb.kk_bip <= (i == tr.size - 1) ? 0 : 1;
        @(vif.master_cb);
        tr.data[i] = vif.master_cb.kk_data_in;
      end
      vif.master_cb.kk_bip <= 'z;
    end
    `uvm_info("MSTR_DRV", $sformatf("Responded addr=%0h, size=%0d, data=%0p, read=%0d, write=%0d, ID=%0d",
                                    tr.addr, tr.size, tr.data, tr.read, tr.write, tr.get_transaction_id()), UVM_LOW)
  endtask
endclass
