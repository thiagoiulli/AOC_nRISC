module mem_dados_tb;
  reg clk, write_enable;
  reg [7:0] DataWrite, Address;

  wire [7:0] DataRead;

  mem_dados uut (clk, write_enable, Address, DataWrite, DataRead);

  always #3 clk = ~clk;

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, mem_dados_tb);
    clk = 0;
    write_enable = 0;
    Address = 0;
    DataWrite = 0;

    #2

    @(posedge clk);
    Address = 8'b11000000;
    DataWrite = 8'b11111111;
    #2;
    write_enable = 1;

    @(negedge clk); #1;
    write_enable = 0;
    Address = 8'b11000000;
    $display(DataRead);

    @(posedge clk); #1;
    Address = 8'b00000000;
    $display(DataRead);

    @(negedge clk); #1;
    Address = 8'b00001000;
    $display(DataRead);

    #2
    $finish;
  end
endmodule
