module tb_nRisc;
  reg clock;

  nRisc uut (
    .clock(clock)
  );
 
  always #3 clock = ~clock;

  initial begin
    clock = 1;
    $display("Starting nRISC Simulation...");

    #3000;

    $display("Simulation Finished.");
    $finish;
  end
  
  initial begin
    forever
      begin //debugar
        $display("Time: %0t | PC: %b | Inst: %b | REG1: %b | | REG2: %b | REG3: %b | ULA_A: %b | ULA_B: %b | ULA_OUT: %b | ULA_OP: %b | I: %b | MAIOR: %b | DataW: %b | WER: %b | RegW: %b",
                 $time, uut.pc_saida, uut.instrucao, uut.inst_registradores.registers[1], uut.inst_registradores.registers[2], uut.inst_registradores.registers[3], uut.ula_srcA, uut.ula_srcB, uut.ula_result, uut.ULAop, uut.inst_dados.registers[14], uut.inst_dados.registers[15], uut.DataWrite, uut.WriteEnable_reg, uut.RegWrite);
             
    // parar simulaçao no halt
    	if (uut.HALT) begin
        	$display("HALT instruction detected. Stopping simulation.");
        	$finish;
    	end
        #1;
      end
  end

endmodule