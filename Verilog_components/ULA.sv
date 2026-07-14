module ULA (ULAop, A, B, saida);
  input [1:0] ULAop;
  input [7:0] A,B;
  output reg [7:0] saida;
  always @(*) begin
    case (ULAop)
      0: saida <= A + B;
      1: saida <= (A == B);
      2: saida <= (A < B);
      endcase
	end
endmodule