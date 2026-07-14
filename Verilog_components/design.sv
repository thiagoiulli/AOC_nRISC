`include "Controle.sv"
`include "ULA.sv"
`include "PC.sv"
`include "registradores.sv"
`include "mem_dados.sv"
`include "mem_instrucao.sv"
`include "soma.sv"
`include "mux_2.sv"
`include "mux_2_2bit.sv"
`include "mux_3.sv"
`include "comparador.sv"

module nRisc (input wire clock);

  wire [7:0] instrucao;
  wire JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg, RegEsc, comparador_saida, and_saida;
  wire [1:0] EscReg, ULAop, RegWrite;
  wire [7:0] pc_entrada, pc_saida, ula_srcA, ula_srcB, ula_result, DataWrite, Data1, Data2, DadosRead, saida_soma, muxjump_saida, ext_sinal;


  Controle inst_Controle (
    .instrucao75(instrucao[7:5]),
    .instrucao0(instrucao[0]),
    .EscReg(EscReg),
    .RegEsc(RegEsc),
    .UlaOp(ULAop),
    .JUMPR(JUMPR),
    .HALT(HALT),
    .ADDI(ADDI),
    .WriteEnable_mem(WriteEnable_mem),
    .WriteEnable_reg(WriteEnable_reg)
  );
  
  assign ext_sinal = {3'b000, instrucao[4:0]}; //cant handle signed values. Since the ula cant handle too, it is better this way.

  ULA inst_ULA (
    .ULAop(ULAop),
    .A(ula_srcA),
    .B(ula_srcB),
    .saida(ula_result)
  );
  
  PC inst_PC (
    .clk(clock),
    .end_novo(pc_entrada),
    .end_instrucao(pc_saida)
  );
  
  registradores inst_registradores (
    .clk(clock),
    .write_enable(WriteEnable_reg),
    .Read1(instrucao[4:3]),
    .Read2(instrucao[2:1]),
    .RegWrite(RegWrite),
    .DataWrite(DataWrite),
    .Data1(Data1),
    .Data2(Data2)
  );
  
  mem_dados inst_dados(
    .clk(clock),
    .write_enable(WriteEnable_mem),
    .Address(Data2),
    .DataWrite(Data1),
    .DataRead(DadosRead)
  );
  
  mem_instrucao inst_inst(
    .clk(clock),
    .Address(pc_saida),
    .instrucao(instrucao)
  );
  
  soma inst_soma(
    .a(8'b00000001),
    .b(pc_saida),
    .res(saida_soma)
  );
  
  mux_3 inst_fescreg(
    .a(ula_result),
    .b(DadosRead),
    .c(Data2),
    .control(EscReg),
    .out(DataWrite)
  );
  
  mux_2_2bit inst_regesc(
    .a(2'b01),
    .b(instrucao[4:3]),
    .control(RegEsc),
    .out(RegWrite)
  );
  
  comparador inst_comp(
    .a(8'b00000001),
    .b(Data1),
    .out(comparador_saida)
  );
  
  assign and_saida = comparador_saida & JUMPR;
  
  mux_2 inst_jumpmux(
    .a(saida_soma),
    .b(Data2),
    .control(and_saida),
    .out(muxjump_saida)
  );
  
  mux_2 inst_haltmux(
    .a(muxjump_saida),
    .b(pc_saida),
    .control(HALT),
    .out(pc_entrada)
  );
  
  mux_2 inst_ula1(
    .a(Data1),
    .b(8'b00000000),
    .control(ADDI),
    .out(ula_srcA)
  );
  
  mux_2 inst_ula2(
    .a(Data2),
    .b(ext_sinal),
    .control(ADDI),
    .out(ula_srcB)
  );


endmodule