module mem_instrucao (
    input wire clk,
  	input wire [7:0] Address,
  	output wire [7:0] instrucao
);
  reg [7:0] registers [0:255]; //256 registradores de 8 bits, 256 palavras de memoria
  
  initial begin
    registers[0] = 8'b01001111; //codigo do programa
    registers[1] = 8'b01111010;
    registers[2] = 8'b01001110;
    registers[3] = 8'b01110010;
    registers[4] = 8'b01110100;
    registers[5] = 8'b00010111;
    registers[6] = 8'b00111011;
    registers[7] = 8'b01001011;
    registers[8] = 8'b10111010;
    registers[9] = 8'b01001111;
    registers[10] = 8'b10010010;
    registers[11] = 8'b01001110;
    registers[12] = 8'b01110010;
    registers[13] = 8'b01000001;
    registers[14] = 8'b00001100;
    registers[15] = 8'b00110011;
    registers[16] = 8'b01001110;
    registers[17] = 8'b10010010;
    registers[18] = 8'b01001101;
    registers[19] = 8'b00010011;
    registers[20] = 8'b10101000;
    registers[21] = 8'b11100000;
  end

   assign instrucao = registers[Address];

endmodule