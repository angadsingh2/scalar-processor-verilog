`timescale 1ns/1ps

module tb;

reg clk;
reg [31:0] instr;

processor uut(
    .clk(clk),
    .instr(instr)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    // waveform dump
    $dumpfile("sim.vcd");
    $dumpvars(0, tb);

    clk = 0;

    // Initialize registers
    uut.rf0.regs[0] = 10;
    uut.rf0.regs[1] = 5;

    // ADD R2 = R0 + R1
    instr = {3'b000, 3'b000, 3'b001, 3'b010, 20'b0};
    #10;

    // SUB R3 = R0 - R1
    instr = {3'b001, 3'b000, 3'b001, 3'b011, 20'b0};
    #10;

    // MUL R4 = R0 * R1
    instr = {3'b010, 3'b000, 3'b001, 3'b100, 20'b0};
    #10;

    $finish;
end

endmodule