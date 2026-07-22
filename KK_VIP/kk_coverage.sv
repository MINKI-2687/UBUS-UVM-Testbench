class kk_coverage extends uvm_subscriber #(kk_transfer);
  `uvm_component_utils(kk_coverage)

  kk_transfer req;

  covergroup cov_trans;
    option.per_instance = 1;
    option.comment = "Protocol Functional Coverage";  // 전체 설명 추가
    // 1. 주소 커버리지
    ADDR: coverpoint req.addr {
      option.weight = 1;  // 중요도 설정 (기본 1)
      bins zero_addr = {0};
      bins max_addr = {16'hFFFF};
      bins low_range = {[1 : 1023]};
      bins mid_range = {[1024 : 16'hBFFF]};
      bins high_range = {[16'hC000 : 16'hFFFE]};
    }
    // 2. 방향 및 순서 커버리지
    DIRECTION: coverpoint req.read {
      bins read = {1};
      bins write = {0};
      // RMW 검증: Write(0) -> Read(1) 전이 확인
      bins write_followed_by_read = (0 => 1);
      bins read_followed_by_write = (1 => 0);
    }
    // 3. 크기 커버리지
    SIZE: coverpoint req.size {
      bins size_1 = {1}; 
      bins size_2 = {2}; 
      bins size_4 = {4}; 
      bins size_8 = {8};
    }
    // 4. 에러 응답 커버리지 
    RESP_ERROR: coverpoint req.error {
      bins ok = {0}; 
      bins error = {1};
    }
    // 5. Cross Coverage
    SIZE_X_DIRECTION: cross SIZE, DIRECTION;
    ADDR_X_DIRECTION: cross ADDR, DIRECTION;
  endgroup

  function new(string name = "kk_coverage", uvm_component parent = null);
    super.new(name, parent);
    cov_trans = new();
  endfunction

  virtual function void write(kk_transfer t);
    // 디버깅용 로그
    `uvm_info("COVERAGE", $sformatf(
              "Sampling: addr=0x%0h size=%0d type=%s", t.addr, t.size, (t.read ? "READ" : "WRITE")),
              UVM_HIGH)

    this.req = t;
    cov_trans.sample();
  endfunction
endclass
