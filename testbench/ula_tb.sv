module ULA_tb;

  reg [1:0] ULAop;
  reg [7:0] A;
  reg [7:0] B;
  wire [7:0] saida;

  ULA uut (ULAop, A, B, saida);

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, ULA_tb);
    ULAop = 0;
    A = 0;
    B = 0;
    #2
    //caso 0 - adicao
    ULAop = 2'b00;
    A = 8'd15;
    B = 8'd10;
    #2;
    $display("Addition  | A = %3d, B = %3d | saida = %3d (Expected: 25)", A, B, saida);
    //caso 1 comparacao
    ULAop = 2'b01;
    A = 8'd42;
    B = 8'd42;
    #2;
    $display("Equality  | A = %3d, B = %3d | saida = %3d (Expected: 1)", A, B, saida);

    A = 8'd42;
    B = 8'd99;
    #2;
    $display("Equality  | A = %3d, B = %3d | saida = %3d (Expected: 0)", A, B, saida);
    //caso 2 menor que
    ULAop = 2'b10;
    A = 8'd5;
    B = 8'd12;
    #2;
    $display("Less Than | A = %3d, B = %3d | saida = %3d (Expected: 1)", A, B, saida);

    A = 8'd20;
    B = 8'd12;
    #2;
    $display("Less Than | A = %3d, B = %3d | saida = %3d (Expected: 0)", A, B, saida);
    $finish;
    end
endmodule
