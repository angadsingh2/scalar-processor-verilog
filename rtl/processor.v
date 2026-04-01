module processor (
    input clk,
    input [31:0] instr
);

wire [2:0] op, rs1, rs2, rd;
wire [31:0] a, b, result;

// Decode
decode d0(
    .instr(instr),
    .op(op),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd)
);

// Register File
reg_file rf0(
    .clk(clk),
    .we(1'b1),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .wd(result),
    .rd1(a),
    .rd2(b)
);

// ALU
alu alu0(
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

endmodule