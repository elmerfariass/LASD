module Parallel_IN  #(
    parameter DATA_WIDTH = 32
) (
    input  logic [7:0]  address, // Endereço
    input  logic [DATA_WIDTH-1:0] mem_data, // Dados da memória
    input  logic [DATA_WIDTH-1:0] data_in, // Entrada paralela
    output logic [DATA_WIDTH-1:0] RegData // Dados para o registrador
);
    
    assign RegData = (address == 8'hFF) ? data_in : mem_data;
    
endmodule
