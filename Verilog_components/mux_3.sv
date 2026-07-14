module mux_3 (input wire [7:0] a, input wire [7:0] b, input wire [7:0] c, input wire [1:0] control, output reg [7:0] out);
  
  always @(*) begin
    case (control)
            2'b00: out <= a;
            2'b01: out <= b;
            2'b10: out <= c;
//             2'b11: out <= d;
        endcase
    end
  
endmodule