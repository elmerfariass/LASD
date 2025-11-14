module Parallel_out #(
    parameter DATA_WIDTH = 32
) (
    input  logic        clk,    // Clock
    input  logic        rst,    // Reset
    input  logic        en,     // Enable
    input  logic [7:0]  address, // Endereço
    input  logic [DATA_WIDTH-1:0] RegData, // Dados do registrador para saída paralela
    output logic [DATA_WIDTH-1:0] data_out // Saída paralela
);
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 32'b0;
        end else if (en && (address == 8'hFF)) begin
            data_out <= RegData;
        end
    end
endmodule