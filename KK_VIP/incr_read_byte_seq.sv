class incr_read_byte_seq extends kk_base_seq;
  `uvm_object_utils(incr_read_byte_seq)

  function new(string name = "incr_read_byte_seq");
    super.new(name);
  endfunction

  kk_master_read_word_seq master_read_word_seq0 = null;

  rand bit [15:0] start_address;
  rand int unsigned count;
  rand int unsigned size;

  constraint c_size {size inside {1, 2, 4, 8};}
  constraint count_ct {
    count > 0;
    count < 20;
  }

  virtual task body();
    `uvm_info(get_type_name(), $sformatf("%s starting with count = %0d", get_sequence_path(), count
              ), UVM_MEDIUM);
    repeat (count) begin
      `uvm_do_with(master_read_word_seq0,
                   {master_read_word_seq0.start_addr == start_address; master_read_word_seq0.r_data.size == local::size;})
      start_address += master_read_word_seq0.req.size;
    end
  endtask
endclass
