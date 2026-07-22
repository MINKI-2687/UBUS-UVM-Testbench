class kk_transfer extends uvm_sequence_item;
  rand bit          [15:0] addr;
  rand bit          [ 7:0] data  [];
  rand int unsigned        size;
  rand bit                 read,     write;
  rand bit                 error;

  `uvm_object_utils_begin(kk_transfer)
    `uvm_field_int(addr, UVM_DEFAULT)
    `uvm_field_int(size, UVM_DEFAULT)
    `uvm_field_int(read, UVM_DEFAULT)
    `uvm_field_int(write, UVM_DEFAULT)
    `uvm_field_array_int(data, UVM_DEFAULT)
    `uvm_field_int(error, UVM_DEFAULT)
  `uvm_object_utils_end

  constraint valid {data.size() == size;}
  constraint a {(read == 1) ^ (write == 1);}
  constraint b {size inside {1, 2, 4, 8};}

  function new(string name = "kk_transfer");
    super.new(name);
    `uvm_info("TRACE", $sformatf("%m"), UVM_HIGH);
  endfunction
endclass

