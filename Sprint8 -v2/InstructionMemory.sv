/*



#( 
    parameter ADDR_WIDTH = 10  // Largura do endereço (parametrizável)
)(
    input  logic [31:0] A,  // Endereço de 32 bits (PC)
    output logic [31:0] RD  // Saída de 32 bits (instrução completa)
);

    localparam MEM_SIZE = 2**ADDR_WIDTH; // Tamanho da memória baseado no endereço

    logic [7:0] mem [0:MEM_SIZE-1]; // Memória de 8 bits (cada posição é um byte)

    // Inicializa memória a partir do arquivo .txt
    initial begin
        $readmemh("instruction_memory.txt", mem);
    end

    // Leitura da instrução (4 bytes consecutivos) usando PC[31:2]
    assign RD = {mem[A[31:2]], mem[A[31:2]+1], mem[A[31:2]+2], mem[A[31:2]+3]};

endmodule
*/


module InstructionMemory #(
    parameter ADDR_WIDTH = 10  // Largura do endereço parametrizável (10 a 32 bits)
)(
    input  logic [ADDR_WIDTH-1:0] A,  // Endereço da instrução
    output logic [31:0] RD      // Instrução de 32 bits
);

    always_comb begin
        case (A)
            8'h00: RD = 32'h00700093; //addi x1,x0,7 
            8'h04: RD = 32'h00300193; //addi x3,x0,3
            8'h08: RD = 32'hfff00113; // addi x2,x0,0xffffffff 
            8'h0C: RD = 32'h00110113; // addi x2,x2,1 
            8'h10: RD = 32'h003123b3; // slt x7,x2,x3  
            8'h14: RD = 32'hfe208ae3; // beq x1,x2,0xfffffff4
            8'h18: RD = 32'hfe000ae3; // beq x0,x0,0xfffffff4    
            default: RD = 32'h00000000; // NOP para endereços inválidos
        endcase
    end
endmodule


