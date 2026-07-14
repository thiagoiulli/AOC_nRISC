module Controle_tb;

  reg [2:0] instrucao75;
  reg instrucao0;

  wire RegEsc;
  wire JUMPR;
  wire HALT;
  wire ADDI;
  wire WriteEnable_mem;
  wire WriteEnable_reg;
  wire [1:0] EscReg;
  wire [1:0] UlaOp;

  Controle uut (
    .instrucao75(instrucao75),
    .instrucao0(instrucao0),
    .EscReg(EscReg),
    .RegEsc(RegEsc),
    .UlaOp(UlaOp),
    .JUMPR(JUMPR),
    .HALT(HALT),
    .ADDI(ADDI),
    .WriteEnable_mem(WriteEnable_mem),
    .WriteEnable_reg(WriteEnable_reg)
  );

  integer i, j;

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, Controle_tb);
    for (i = 0; i < 8; i = i + 1) begin
      for (j = 0; j < 2; j = j + 1) begin

        instrucao75 = i;
        instrucao0 = j;
        #1;
        $display("%b\t%b\t|%b\t%b\t%b\t%b\t%b\t%b\t%b\t%b", instrucao75, instrucao0, EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg);
      end
    end
    $finish;
  end

endmodule
