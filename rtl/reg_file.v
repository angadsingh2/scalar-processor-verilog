module reg_file (
    input clk,
    input we,
    input [2:0] rs1, rs2, rd,
    input [31:0] wd,
    output [31:0] rd1, rd2
);

reg [31:0] regs [7:0];  // 8 registers

assign rd1 = regs[rs1];
assign rd2 = regs[rs2];

always @(posedge clk) begin
    if (we)
        regs[rd] <= wd;
end

endmodule