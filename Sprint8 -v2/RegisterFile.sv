module RegisterFile (
    input  logic        clk,       // Clock
    input  logic        rst,       // Reset
    input  logic        we3,       // Write Enable
    input  logic [31:0] wd3,       // Write Data
    input  logic [4:0]  wa3,       // Write Address
    input  logic [4:0]  ra1,       // Read Address 1
    input  logic [4:0]  ra2,       // Read Address 2
    output logic [31:0] rd1,       // Read Data 1
    output logic [31:0] rd2,        // Read Data 2
	 output logic [7:0] x0,x1,x2,x3,x4,x5,x6,x7
);

    logic [31:0] registers [31:0];

	 assign x0 = registers[0];
	 assign x1 = registers[1];
	 assign x2 = registers[2];
	 assign x3 = registers[3];
	 assign x4 = registers[4];
	 assign x5 = registers[5];
	 assign x6 = registers[6];
	 assign x7 = registers[7];
	 
    assign rd1 = registers[ra1];
    assign rd2 = registers[ra2];

    always_ff @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Reset assíncrono: zera todos os registradores
            for (int i = 0; i < 32; i++) begin
                registers[i] <= 32'b0;
            end
        end else if (we3 && wa3 != 5'b0) begin
            // Escreve no registrador selecionado, exceto $0
            registers[wa3] <= wd3;
        end
    end
endmodule
