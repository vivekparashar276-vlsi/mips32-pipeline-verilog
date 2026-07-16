# MIPS 32-bit 5-Stage Pipeline (Verilog)

5-stage pipelined MIPS processor written in Verilog. Made this while learning
computer architecture. Two phase clock (clk1, clk2), stages IF, ID, EX, MEM, WB.

Instructions supported: ADD, SUB, AND, OR, SLT, MUL, ADDI, SUBI, SLTI, LW, SW,
BEQZ, BNEQZ, HLT.

## Files
- `pipe_MIPS32.v` - the processor
- `processor_tb.v` - testbench (runs a small program)

## Run (Icarus Verilog)
```
iverilog -o mips pipe_MIPS32.v processor_tb.v
vvp mips
```

The test program does R4 = R1+R2 and R5 = R4+R3. Output:
```
R1=10 R2=20 R3=25 R4=30 R5=55
```

No forwarding yet, so I put NOP instructions between dependent ones to avoid
data hazards. Want to add forwarding later.

## Output waveform
Registers getting updated as the program runs (R4 becomes 30, R5 becomes 55):

![waveform](output_waveform.png)
