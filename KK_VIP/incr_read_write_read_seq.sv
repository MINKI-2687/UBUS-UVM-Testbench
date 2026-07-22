class incr_read_write_read_seq extends kk_base_seq;
  `uvm_object_utils(incr_read_write_read_seq)

  function new(string name = "incr_read_write_read_seq");
    super.new(name);
  endfunction

  incr_read_byte_seq read0;
  incr_write_byte_seq write0;
  incr_read_byte_seq read1;
  rand int unsigned rwr_size;

  constraint c_size {rwr_size inside{1, 2, 4,8};}

  rand bit [15:0] start_address = 16'h1000;

  virtual task body();
    `uvm_info(get_type_name(), $sformatf("%s starting sequence", get_sequence_path()), UVM_MEDIUM);
    `uvm_do_with(read0, {count == 1; start_address == local::start_address;})
    `uvm_do_with(write0, {count == 1; start_address == local::start_address; size == rwr_size;})
    `uvm_do_with(read1, {count == 1; start_address == local::start_address; size == rwr_size;})
  endtask
endclass
