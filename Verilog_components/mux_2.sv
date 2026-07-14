module mux_2 (input wire [7:0] a, input wire [7:0] b, input wire control, output reg [7:0] out);
  
  always @(*) begin
    case (control)
            2'b00: out <= a;
            2'b01: out <= b;
        endcase
    end
  
endmodule