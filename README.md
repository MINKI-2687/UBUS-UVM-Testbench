# 📝 KK - UBUS Protocol UVM VIP

**UBUS Protocol** 검증을 위한 UVM 기반의 Verification IP 및 Testbench 환경입니다.

## 1. 📖 프로젝트 개요 (Project Overview)
본 프로젝트는 **UBUS (Universal Bus) Protocol**을 준수하는 Master와 Slave Agent를 구현하고, 이를 검증하기 위한 완전한 UVM 환경을 제공합니다.
1개의 Master와 1개의 Slave가 연결된 구조(1M-1S)를 기본으로 하며, 다양한 트랜잭션 시나리오를 통해 프로토콜의 무결성을 검증합니다.

## 2. 🏗️ UVM 아키텍처 (UVM Architecture)
계층적인 UVM 컴포넌트 구조를 통해 재사용성과 확장성을 확보했습니다.

### 🔹 UVM 계층 구조 (Hierarchy)
```
uvm_test_top (kk_test_base)
 └── env (kk_env)
      ├── virtual_sqr (kk_virtual_sqr)
      ├── cov (kk_coverage)
      ├── scb (kk_scoreboard)
      ├── m_agt (kk_master_agt)
      │    ├── sqr (kk_master_sqr)
      │    ├── drv (kk_master_drv)
      │    └── mon (kk_master_mon)
      └── s_agt (kk_slave_agt)
           ├── sqr (kk_slave_sqr)
           ├── drv (kk_slave_drv)
           └── mon (kk_slave_mon)
```

### 🔹 Agent 구조
- **Master Agent (`kk_master_agt`)**:
  - `Driver`: UBUS Master 프로토콜에 맞춰 Read/Write 트랜잭션을 구동
  - `Monitor`: 버스 신호를 모니터링하여 트랜잭션 수집
  - `Sequencer`: 다양한 시나리오의 시퀀스 중재
- **Slave Agent (`kk_slave_agt`)**:
  - `Driver`: Master의 요청에 대해 응답(REQ/RSP) 및 데이터 제공
  - `Monitor`: Slave 관점에서의 버스 활동 모니터링

### 🔹 검증 환경 (`kk_env`)
- **Scoreboard**: Master와 Slave 모니터에서 수집된 패킷을 비교하여 데이터 무결성 검증
- **Coverage Collector**: 버스 프로토콜의 기능적 커버리지(Address, Size, Direction) 수집
- **Virtual Sequencer**: Master와 Slave 시퀀서 간의 동기화 및 시나리오 제어

## 3. 🗂️ 디렉토리 구조 (Directory Structure)
```
.
├── KK_VIP
│   ├── packages
│   │   ├── kk_test_pkg.sv
│   │   ├── kk_env_pkg.sv
│   │   └── kk_stimulus_pkg.sv
│   ├── kk_tb_top.sv
│   ├── kk_master_if.sv
│   ├── kk_slave_if.sv
│   ├── kk_interconnect.sv
│   ├── kk_test_base.sv
│   ├── kk_env.sv
│   ├── kk_virtual_seq_env.sv
│   ├── kk_virtual_sqr.sv
│   ├── kk_virtual_seq.sv
│   ├── kk_scoreboard.sv
│   ├── kk_coverage.sv
│   ├── kk_base_seq.sv
│   ├── incr_read_byte_seq.sv
│   ├── incr_write_byte_seq.sv
│   ├── incr_read_write_read_seq.sv
│   ├── read_modify_write_seq.sv
│   ├── kk_full_coverage_seq.sv
│   └── kk_transfer.sv
├── master_vip
│   ├── kk_master_agt.sv
│   ├── kk_master_drv.sv
│   ├── kk_master_mon.sv
│   ├── kk_master_sqr.sv
│   ├── kk_master_write_word_seq.sv
│   └── kk_master_read_word_seq.sv
├── slave_vip
│   ├── kk_slave_agt.sv
│   ├── kk_slave_drv.sv
│   ├── kk_slave_mon.sv
│   ├── kk_slave_sqr.sv
│   └── kk_slave_seq.sv
└── sim
    ├── run.sh
    ├── Makefile
    └── build
```

## 4. ✨ 주요 기능 및 시나리오 (Features & Scenarios)
### ✅ Supported Transactions
- **Single Read/Write**: 기본 1 word 전송
- **Burst Read/Write**: 연속적인 데이터 전송 (Size: 1, 2, 4, 8)
- **Error Injection**: 프로토콜 에러 주입 및 처리 검증

### ✅ Verification Strategy
- **Random Test**: 무작위 주소 및 데이터 생성을 통한 1차 검증
- **Directed Test**: Corner Case (Zero/Max Address, Boundary conditions) 검증
- **Functional Coverage**:
  - `ADDR`: Zero, Max, Low, Mid, High 영역 커버
  - `DIRECTION`: Read/Write 및 R→W, W→R 전이 커버
  - `kk_full_coverage_seq`를 통해 100% 커버리지 달성 지원

## 5. 🚀 시뮬레이션 실행 (How to Run)

`sim/` 디렉토리에서 **Makefile** 또는 **run.sh** 스크립트를 사용하여 시뮬레이션을 실행할 수 있습니다.

### 📂 환경 설정
```bash
cd sim
```

### 🛠️ Makefile 사용 (권장)
Makefile을 사용하면 컴파일, 시뮬레이션, 웨이브폼 확인을 간편하게 수행할 수 있습니다.

| 명령어 | 설명 |
| :--- | :--- |
| `make` | 전체 실행 (컴파일 + 시뮬레이션) |
| `make comp` | 컴파일만 실행 |
| `make run` | 시뮬레이션만 실행 (컴파일된 파일 필요) |
| `make wave` | Verdi 웨이브폼 열기 |
| `make clean` | 생성된 파일 삭제 |

**`run.sh` 실행(선택):**
```bash
# 📜 Shell Script 사용 (run.sh)
`run.sh` 스크립트는 내부적으로 clean, compile, run 단계를 모두 수행합니다.

# 스크립트 실행 (기본값: kk_test_base)
./run.sh
```