module PC (
    input  logic clk, rst,
    input  logic [31:0] PCin,
    output logic [31:0] PC
);
    always_ff @(posedge clk or negedge rst) begin
        if (!rst)
            PC <= 32'b0;
        else
            PC <= PCin;
    end
endmodule
