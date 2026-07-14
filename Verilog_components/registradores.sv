module registradores (
    input wire clk,
  	input wire write_enable,
  	input wire [1:0] Read1,
    input wire [1:0] Read2,
  	input wire [1:0] RegWrite,
  	input wire [7:0] DataWrite,
  	output wire [7:0] Data1,
  	output wire [7:0] Data2
);
  reg [7:0] registers [0:3]; //4 registradores de 8 bits
  
  initial begin
    registers[0] = 8'b00000000; //reg[0] = 0
  end

  always @(negedge clk) begin //escreve na descida do clock
      if (write_enable) begin
          registers[RegWrite] <= DataWrite;
        end
    registers[0] <= 8'b00000000; // reg[0] setado com 0 pra sempre
    end
  
  assign Data1 = registers[Read1];
  assign Data2 = registers[Read2];
  
//   always @(posedge clk) begin //le na subida do clock
//     Data1 <= registers[Read1]; 
//   	Data2 <= registers[Read2];
//   end
  
endmodule