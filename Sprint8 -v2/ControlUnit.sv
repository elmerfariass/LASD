/*
module ControlUnit( input [6:0]Op, input [2:0]Funct3, input [6:0]Funct7, output logic Branch, output logic RegWrite, output logic [1:0]ImmSrc, output logic ULASrc, output logic [2:0]ULAControl, output logic MemWrite, output logic ResultSrc); 
		
	always @(*) 
				casex({Op,Funct3,Funct7}) 
					17'b01100110000000000 : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1xx0000000; 
					17'b01100110000100000 : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1xx0001000;
					17'b01100111110000000 : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1xx0010000; 
					17'b01100111100000000 : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1xx0011000;
					17'b01100110100000000 : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1xx0101000;
					17'b0010011000xxxxxxx : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1001000000;
					17'b0000011010xxxxxxx : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b1001000010;
					17'b0100011010xxxxxxx : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b00110001x0; 
					17'b1100011000xxxxxxx : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b01000010x1; 
					default : {RegWrite,ImmSrc,ULASrc,ULAControl,MemWrite,ResultSrc,Branch} = 10'b0000000000;

				endcase 				
	endmodule

*/



module ControlUnit (
    input logic [6:0] Op,
    input logic [2:0] Funct3,
    input logic [6:0] Funct7,
    output logic [1:0] ImmSrc,
    output logic RegWrite,
    output logic ULASrc,
    output logic [2:0] ULAControl,
    output logic  MemWrite,
    output logic ResultSrc,
    output logic Branch
);
    always_comb begin
        RegWrite = 0;
        ULASrc = 0;
        ULAControl = 3'b000;
        ImmSrc = 0;
        MemWrite = 0;
        ResultSrc = 0;
        Branch = 0;


        case (Op)
            7'b0110011: begin // Tipo R
                RegWrite = 1;
                ULASrc = 0;
                ImmSrc = 2'b00;
                MemWrite = 0;
                ResultSrc = 0;
                Branch = 0;

                case (Funct3)
                    3'b000: ULAControl =
                      (Funct7 == 7'b0000000) ? 3'b000 :  (Funct7 == 7'b0100000) ? 3'b001 : //ADD E SUB
                                              3'b000; // Default
                    3'b111: ULAControl = 3'b010; // AND
                    3'b110: ULAControl = 3'b011; // OR
                    //3'b100: ULAControl = 3'b100; XOR
                    3'b010: ULAControl = 3'b101; // SLT
                    default: ULAControl = 3'b000;
                endcase
            end
            
            7'b0010011: begin // Tipo I (ADDI)
                RegWrite = 1;
                ULASrc = 1;
                ImmSrc = 2'b00; // Imediato
                MemWrite = 0;
                ResultSrc = 0;
                Branch = 0;

                case (Funct3)
                    3'b000: ULAControl = 3'b000; // ADDI
                    default: ULAControl = 3'b000;
                endcase
            end

            7'b0000011: begin // Tipo I (LW)
                RegWrite = 1;
                ULASrc = 1;
                ImmSrc = 2'b00;
                MemWrite = 0;
                ResultSrc = 1;  // Load
                Branch = 0;
                case (Funct3)
                    3'b010: ULAControl = 3'b000; // LW
                    default: ULAControl = 3'b000;
                endcase
            end
            7'b0100011: begin // Tipo S (SW)
                RegWrite = 0;
                ULASrc = 1;
                ImmSrc = 2'b01;
                MemWrite = 1;
                ResultSrc = 0;
                Branch = 0;
                case (Funct3)
                    3'b010: ULAControl = 3'b000; // SW
                    default: ULAControl = 3'b000;
                endcase                
            end
            7'b1100011: begin // Tipo BEQ 
                RegWrite = 0;
                ULASrc = 0;
                ImmSrc = 2'b10;
                MemWrite = 0;
                ResultSrc = 0;// 1'bx?
                Branch= 1;
                case (Funct3)
                    3'b000: ULAControl = 3'b001; 
                    default: ULAControl = 3'b000;
                endcase  
            end

            default: begin
                RegWrite = 0;
                ULASrc = 0;
                ULAControl = 3'b000;
                ImmSrc = 2'b00;
                MemWrite = 0;
                ResultSrc = 0;
                Branch = 0;

            end
        endcase
    end
endmodule
