# nRISC 8bit

## Currently supported instructions

| Instruction | Description | Syntax | OPCode | FUNCT |
| ------------|:-----------:|:------:|:------:|:-----:|
| [ADD](#arithmetic-instructions-add-slt-cmp-mov) | Sum Rt and Rs, the value is stored at $1 | ADD Rs, Rt | 000 | 0 |
| [SLT](#arithmetic-instructions-add-slt-cmp-mov) | Compare Rs and Rt. If Rs is less than Rt, sets $1 to 1. Else, sets to 0 | SLT Rs, Rt | 000 | 1 |
| [CMP](#arithmetic-instructions-add-slt-cmp-mov) | Compare Rs and Rt. If Rs is equal Rt, sets $1 to 1. Else, sets to 0 | CMP Rs, Rt | 001 | 0 |
| [MOV](#arithmetic-instructions-add-slt-cmp-mov) | Move content from Rs to Rd | MOV Rd, Rs | 001 | 1 |
| [ADDI](#arithmetic-with-immediate-addi) | Sum $0 to offset and stores it in $1 | ADDI offset | 010 | X | 
| [LOAD](#memory-instructions-load-store) | Load the value from address stored at Rs and stores it on Rd | LOAD Rd, Rs | 011 | X |
| [STORE](#memory-instructions-load-store) | Store the value in Rs at the address in Rd | STORE Rs, Rd | 100 | X |
| [JMPR](#jump-instructions-jumpr) | Inconditionnal jump. If Rs is equal to 1, jump to Rd. Else, does nothing | JMPR Rs, Rd | 101 | X |
| [HALT](#halt-instructions-halt) | Stop excecution of the CPU | HALT | 111 | X |

### Arithmetic instructions (ADD, SLT, CMP, MOV)
| Opcode | Rs | Rt | Funct |
|:------:|:--:|:--:|:-----:|
| 3 bits | 2 bits | 2 bits | 1 bit |

### Arithmetic with immediate (ADDI)
| Opcode | offset |
|:------:|:------:|
| 3 bits | 5 bits |

### Memory instructions (LOAD, STORE)
| Opcode | Rs | Rd | Unused |
|:------:|:--:|:--:|:------:|
| 3 bits | 2 bits | 2 bits | 1 bit |

### Jump instructions (JUMPR)
| Opcode | Rs | Rd | Unused |
|:------:|:--:|:--:|:------:|
| 3 bits | 2 bits | 2 bits | 1 bit |

### Halt instructions (HALT)
| Opcode | Unused |
|:------:|:------:|
| 3 bits | 5 bits |

## To do:
- [ ] Process negative numbers
- [ ] Implement a way to allow the CPU to call other functions
