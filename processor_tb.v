module processor_tb;
  reg clk1, clk2;
  integer k;
  pipe_MIPS32 mips(clk1, clk2);

  // two phase clock
  initial begin
    clk1 = 0; clk2 = 0;
    repeat (50) begin
      #5 clk1 = 1; #5 clk1 = 0;
      #5 clk2 = 1; #5 clk2 = 0;
    end
  end

  initial begin
    for (k = 0; k < 32; k = k + 1) mips.REGISTER[k] = k;
    mips.PC = 0;
    mips.HALTED = 0;
    mips.TAKEN_BRANCH = 0;
    // pipeline regs reset karna padta hai warna X se halt ho jata hai
    mips.IF_ID_IR = 0; mips.ID_EX_IR = 0; mips.EX_MEM_IR = 0; mips.MEM_WB_IR = 0;
    mips.ID_EX_TYPE = 0; mips.EX_MEM_TYPE = 0; mips.MEM_WB_TYPE = 0;
    mips.EX_MEM_COND = 0;

    // program: R4 = R1+R2, R5 = R4+R3
    mips.MEM[0] = 32'h2801000a;  // ADDI R1,R0,10
    mips.MEM[1] = 32'h28020014;  // ADDI R2,R0,20
    mips.MEM[2] = 32'h28030019;  // ADDI R3,R0,25
    mips.MEM[3] = 32'h0ce77800;  // nop
    mips.MEM[4] = 32'h0ce77800;  // nop
    mips.MEM[5] = 32'h00222000;  // ADD R4,R1,R2
    mips.MEM[6] = 32'h0ce77800;  // nop
    mips.MEM[7] = 32'h00832800;  // ADD R5,R4,R3
    mips.MEM[8] = 32'hfc000000;  // HLT
  end

  initial begin
    #2000 $display("R1=%0d R2=%0d R3=%0d R4=%0d R5=%0d",
      mips.REGISTER[1],mips.REGISTER[2],mips.REGISTER[3],mips.REGISTER[4],mips.REGISTER[5]);
    $finish;
  end
endmodule
