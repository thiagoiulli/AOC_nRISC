# nRISC 8bit

This is an 8 bit nRISC CPU based on MIPS. I've developed this project and although it works it's not a perfect CPU with many limitations that I pretent to improve later. The code loaded in the instructions memory is an algorithm that gets the higher value in an array and save it to one block of the data memory.

## Registers of the CPU

The CPU have 4 register in total. Represented with `$0`, `$1`, `$2` and `$3`.

`$0` register contains the value `8'd0` and cannot be changed.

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
| [JUMPR](#jump-instructions-jumpr) | Inconditionnal jump. If Rs is equal to 1, jump to Rd. Else, does nothing | JMPR Rs, Rd | 101 | X |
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

## CPU datapath
![Datapath of CPU](/datapath.jpg)

## Control signals
* ADDI: When the ADDI instruction is used, this signal stays active to select the inputs of the mux before the ALU. If it's 1, the ALU1 is a fixed 0 value and the ALU2 is the immediate value passed to the ADDI instruction. If it's 0, ALU inputs come from the bank of registers.
* HALT: Signal that controls the MUX before PC. If the signal is 0, the value of PC is updated normally. If the signal is 1, the value of PC enters a LOOP and dont update anymore, causing the CPU to stop. Only used with HALT instruction.
* JUMPR: Signal that controls if the CPU is going to jump to another instruction or not. When the JUMPR signal is 1, if the value read from the Read1 is 1, the AND from this 2 values is going to be 1. With this, the MUX after the AND is going to be 1  and select the value read from Read2 to be passed to PC.
* REGpESC: Signal that allows to choose the register to be written. If the signal is 0, the value is written to register `$1`. Else, the value is written to the register passed with the instruction.
* FonteEscReg: Signal that controls the mux of the data to be written into the bank of registers. If the signal is 0, the data written comes from ALU. If the signal is 1, the data written comes from the data memory. Else, if the signal is 2, the data comes from the Read2 value of the bank of registers.
* ULAOp: Signal that is used to control what operations ALU will made. If the signal is 0, ALU will add. If the signal is 1, ALU will verify if the two values are equal (bit by bit). And if the signal is 2, ALU compares if ALU1 is less than ALU2.
* WriteEnable_mem: Signal that enable write on the bank of data memory.
* WriteEnable_reg: Signal that enable write on the bank of the registers.

### Table containing the values of the signals in every instruction
| Instruction | FonteEscReg | REGpESC| ULAOp | JUMPR | HALT | ADDI | WriteEnable_mem | WriteEnable_reg |
| ------------|:-----------:|:------:|:-----:|:-----:|:----:|:----:|:---------------:|:---------------:|
| ADD | 00 | 0 | 00 | 0 | 0 | 0 | 0 | 1 |
| SLT | 00 | 0 | 10 | 0 | 0 | 0 | 0 | 1 |
| CMP | 00 | 0 | 01 | 0 | 0 | 0 | 0 | 1 |
| MOV | 10 | 1 | XX | 0 | 0 | X | 0 | 1 |
| ADDI | 00 | 0 | 00 | 0 | 0 | 1 | 0 | 1 |
| LOAD | 01 | 1 | XX | 0 | 0 | X | 0 | 1 |
| STORE | XX | X | XX | 0 | 0 | X | 1 | 0 |
| JUMPR | XX | X | XX | 1 | 0 | X | 0 | 0 |
| HALT | XX | X | XX | X | 1 | X | 0 | 0 |

## To do:
- [ ] Process negative numbers
- [ ] Implement a way to allow the CPU to call other functions
