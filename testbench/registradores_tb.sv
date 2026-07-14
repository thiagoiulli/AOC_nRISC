module registradores_tb;
  reg clk, write_enable;
  reg [1:0] Read1, Read2, RegWrite;
  reg [7:0] DataWrite;

  wire [7:0] Data1, Data2;

  registradores uut (clk, write_enable, Read1, Read2, RegWrite, DataWrite, Data1, Data2);

  always #3 clk = ~clk;

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, registradores_tb);
    clk = 0;
    write_enable = 0;
    Read1 = 0;
    Read2 = 0;
    RegWrite = 0;
    DataWrite = 0;

    #2

    @(posedge clk);
    RegWrite = 2'b10;
    DataWrite = 8'b01010101;
    #2;
    write_enable = 1;

    @(negedge clk); #1;
    write_enable = 0;

    @(posedge clk);
    RegWrite = 2'b11;
    DataWrite = 8'b10101010;
    #2;
    write_enable = 1;

    @(negedge clk); #1;
    write_enable = 0;
    Read1 = 2'b00;
    Read2 = 2'b11;
    $display(Data1, Data2);

    @(posedge clk); #1;
    Read1 = 2'b10;
    $display(Data1);

    #2
    $finish;
  end
endmodule
