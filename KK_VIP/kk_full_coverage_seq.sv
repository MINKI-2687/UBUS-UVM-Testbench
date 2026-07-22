class kk_full_coverage_seq extends kk_base_seq;
  `uvm_object_utils(kk_full_coverage_seq)

  function new(string name = "kk_full_coverage_seq");
    super.new(name);
  endfunction

  virtual task body();
    `uvm_info(get_type_name(), "Starting Clean Full Coverage Sequence...", UVM_MEDIUM)

    // 1. Address & Direction Cross Coverage
    // Pattern: Write -> Read -> Write (Covers all directions)
    // [Zero Address]
    `uvm_do_with(req, {req.addr == 16'h0000; req.write == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr == 16'h0000; req.read == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr == 16'h0000; req.write == 1;})
    get_response(rsp);

    // [Max Address]
    `uvm_do_with(req, {req.addr == 16'hFFFF; req.write == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr == 16'hFFFF; req.read == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr == 16'hFFFF; req.write == 1;})
    get_response(rsp);

    // [Low Range]
    `uvm_do_with(req, {req.addr inside {[1:1023]}; req.write == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[1:1023]}; req.read == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[1:1023]}; req.write == 1;})
    get_response(rsp);

    // [Mid Range]
    `uvm_do_with(req, {req.addr inside {[1024:16'hBFFF]}; req.write == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[1024:16'hBFFF]}; req.read == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[1024:16'hBFFF]}; req.write == 1;})
    get_response(rsp);

    // [High Range]
    `uvm_do_with(req, {req.addr inside {[16'hC000:16'hFFFE]}; req.write == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[16'hC000:16'hFFFE]}; req.read == 1;})
    get_response(rsp);
    `uvm_do_with(req, {req.addr inside {[16'hC000:16'hFFFE]}; req.write == 1;})
    get_response(rsp);

    // 2. Size Coverage
    // Covers SIZE_X_DIRECTION by ensuring Write->Read for all sizes
    for (int i = 0; i < 4; i++) begin
      // Write
      `uvm_do_with(req, {req.size == (1<<i); req.write == 1;})
      get_response(rsp);
      // Read (to create Write->Read transition)
      `uvm_do_with(req, {req.size == (1<<i); req.read == 1;})
      get_response(rsp);
    end
    // 3. Error Coverage
    `uvm_do_with(req, {req.error == 1;})
    get_response(rsp);
    `uvm_info(get_type_name(), "Clean Full Coverage Sequence Completed", UVM_MEDIUM)
  endtask
endclass

