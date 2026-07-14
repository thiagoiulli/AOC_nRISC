module PC_tb;
  reg clk;
  reg [7:0] end_novo;

  wire [7:0] end_instrucao;

  PC uut (clk, end_novo, end_instrucao);

  always #3 clk = ~clk;

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, PC_tb);
    clk = 0;
  	end_novo = 0;

    #2

    @(posedge clk) #1;
    $display(end_instrucao);
    end_novo = 8'b00000100;

    @(negedge clk); #1;
    $display(end_instrucao);

    @(posedge clk) #1;
    $display(end_instrucao);
    end_novo = 8'b00001000;

    @(posedge clk); #1;
    $display(end_instrucao);

    #2
    $finish;
  end
endmodule
