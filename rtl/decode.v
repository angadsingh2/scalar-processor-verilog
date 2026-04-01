module decode (
    input [31:0] instr,
    output [2:0] op,
    output [2:0] rs1,
    output [2:0] rs2,
    output [2:0] rd
);

assign op  = instr[31:29];
assign rs1 = instr[28:26];
assign rs2 = instr[25:23];
assign rd  = instr[22:20];

endmodule