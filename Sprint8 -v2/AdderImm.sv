module AdderImm#(parameter WIDTH=32) (
    input logic [WIDTH-1:0] pc,          // Endereço atual do PC
    input logic [WIDTH-1:0] imm,         // Imediato (já sign-extendido para 32 bits)
    output logic [WIDTH-1:0] branch_addr // Endereço de desvio calculado 32 bits ou 8 bits?
);

    assign branch_addr = pc + imm ; // Soma do PC com o imediato deslocado à esquerda em 2 bits

endmodule
