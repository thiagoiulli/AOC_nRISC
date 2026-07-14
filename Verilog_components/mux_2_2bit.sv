module mux_2_2bit (input wire [1:0] a, input wire [1:0] b, input wire control, output reg [1:0] out);
  
  always @(*) begin
    case (control)
            2'b00: out <= a;
            2'b01: out <= b;
        endcase
    end
  
endmodule