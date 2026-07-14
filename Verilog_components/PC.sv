module PC (
  input wire clk,
  input wire [7:0] end_novo,
  output reg [7:0] end_instrucao
);

  reg [7:0] register; 

  initial begin
    register = 8'b00000000; //pc = 0
  end

  always @(negedge clk) begin //atualiza PC na descida
    register <= end_novo;
  end
  
  always @(posedge clk) begin //le o PC na subida
    end_instrucao <= register; 
  end

endmodule