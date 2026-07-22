class read_modify_write_seq extends kk_base_seq;
  `uvm_object_utils(read_modify_write_seq)

  function new(string name = "read_modify_write_seq");
    super.new(name);
  endfunction

  kk_master_read_word_seq read_byte_seq0;
  kk_master_write_word_seq write_byte_seq0;

  rand bit [15:0] addr_check;
  bit [7:0] m_data_check[];

  virtual task body();
    `uvm_info(get_type_name(), $sformatf("%s starting...", get_sequence_path()), UVM_MEDIUM);

    // READ A RANDOM LOCATION
    `uvm_do_with(read_byte_seq0, {read_byte_seq0.transmit_del == 0;})

    addr_check   = read_byte_seq0.rsp.addr;
    m_data_check = new[read_byte_seq0.rsp.size];
    for (int i = 0; i < read_byte_seq0.rsp.size; i++) begin
      m_data_check[i] = read_byte_seq0.rsp.data[i] + 1;
    end

    // WRITE MODIFIED READ DATA
    `uvm_do_with(write_byte_seq0,
                 {
                  write_byte_seq0.start_addr == addr_check;
                  write_byte_seq0.w_data.size == read_byte_seq0.rsp.size;
                  foreach (write_byte_seq0.w_data[i]) write_byte_seq0.w_data[i] == m_data_check[i];
                  })
    // READ MODIFIED WRITE DATA
    `uvm_do_with(read_byte_seq0,
                 {read_byte_seq0.start_addr == addr_check;
                                  read_byte_seq0.r_data.size == write_byte_seq0.w_data.size;})
    for (int i = 0; i < m_data_check.size; i++) begin
      assert (m_data_check[i] == read_byte_seq0.rsp.data[i])
      else
        `uvm_error(get_type_name(), $sformatf(
                   "%s Read Modify Write Read error!\n\tADDR: %h, EXP: %h, ACT: %h",
                   get_sequence_path(),
                   addr_check,
                   m_data_check[i],
                   read_byte_seq0.rsp.data[i]));
    end
  endtask
endclass
