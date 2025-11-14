module ExtensorSinal (
    input  logic [11:0] imm,
    output logic [31:0] extended
);
    assign extended = {{20{imm[11]}}, imm};
endmodule
