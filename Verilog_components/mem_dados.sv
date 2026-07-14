module mem_dados (
    input wire clk,
  	input wire write_enable,
  	input wire [7:0] Address,
  	input wire [7:0] DataWrite,
  	output wire [7:0] DataRead
);
  reg [7:0] registers [0:255]; //256 registradores de 8 bits, 256 palavras de memoria
  
  initial begin
    registers[0] = 8'd2; //valores declarados na memoria, .data do codigo
    registers[1] = 8'd3;
    registers[2] = 8'd4;
    registers[3] = 8'd5;
    registers[4] = 8'd6;
    registers[5] = 8'd3;
    registers[6] = 8'd9;
    registers[7] = 8'd12;
    registers[8] = 8'd3;
    registers[9] = 8'd1;
    registers[10] = 8'd44;
    registers[11] = 8'd0;
    registers[12] = 8'd8;
    registers[13] = 8'd1;
    registers[14] = 8'd0;
    registers[15] = 8'd0;
  end
    
  assign DataRead = registers[Address]; //le a qualquer momento

  always @(negedge clk) begin //escreve na descida do clock
      if (write_enable) begin
        registers[Address] <= DataWrite;
        end
    end

endmodule