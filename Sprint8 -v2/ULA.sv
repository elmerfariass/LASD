module ULA #(parameter WIDTH=32)(
    input logic [WIDTH-1:0] SrcA,
    input logic [WIDTH-1:0] SrcB,
    input logic [2:0] ULAControl,
    output logic [WIDTH-1:0] ULAResult,
    output logic Z
);

    always_comb begin
        case (ULAControl)
            3'b000: ULAResult = SrcA + SrcB;         // Add
            3'b001: ULAResult = SrcA - SrcB;         // Subtract
            3'b010: ULAResult = SrcA & SrcB;         // And
            3'b011: ULAResult = SrcA | SrcB;         // Or
            3'b101: ULAResult = (SrcA < SrcB) ? 32'b1 : 32'b0; // Set less than (SLT)
            default: ULAResult = 32'b0;
        endcase
    end

    assign Z = (ULAResult == 32'b0) ? 1'b1 : 1'b0; // Flag Z se ULAResult=0 e ULTAResult=1 

endmodule
