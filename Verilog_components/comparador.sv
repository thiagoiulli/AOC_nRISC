module comparador (input wire [7:0] a, input wire [7:0] b, output wire out);
  
  assign out = a & b;
  
endmodule