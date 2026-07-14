module Controle (instrucao75, instrucao0, EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg);
  input [2:0] instrucao75;
  input instrucao0;
  output reg RegEsc, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg;
  output reg [1:0] EscReg, UlaOp;
  always @(instrucao75, instrucao0) begin
    case (instrucao75)
      3'b000: begin
        if (instrucao0 == 1'b1) begin //SLT
          {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b0001000001; 
        end 
        else begin //ADD
          {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b0000000001; 
        end
      end
      
      3'b001: begin
        if (instrucao0 == 1'b1) begin //MOV
          {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b101XX00X01; 
        end 
        else begin //CMP
          {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b0000100001; 
        end
      end
      3'b010: {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b0000000101; //ADDI
      3'b011: {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'b011XX00X01; //LOAD
      3'b100: {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'bXXXXX00X10; //STORE
      3'b101: {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'bXXXXX10X00; //JUMPR
      3'b110: ;
      3'b111: {EscReg, RegEsc, UlaOp, JUMPR, HALT, ADDI, WriteEnable_mem, WriteEnable_reg} <= 10'bXXXXXX1X00; //HALT
      endcase
	end
endmodule