module mem_instrucao_tb;
  reg clk, write_enable;
  reg [7:0] Address;

  wire [7:0] instrucao;

  mem_instrucao uut (clk, Address, instrucao);

  always #3 clk = ~clk;

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, mem_instrucao_tb);
    clk = 0;
    Address = 0;

    #2

    @(posedge clk); #1;
    $display(instrucao);

    @(negedge clk); #1;
    Address = 8'b00001000;
    $display(instrucao);

    @(posedge clk); #1;
    Address = 8'b00010000;
    $display(instrucao);

    #2
    $finish;
  end
endmodule
