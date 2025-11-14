module memory (
    input logic [9:0] A,
    input logic [31:0]WD,
    input logic clk,
    input logic reset,
    input logic WE,
    output logic [31:0] RD
    
);

logic [31:0] mem[1023:0]; //memória de 1024 palavras de 32 bits com um array bidimensional 

assign RD= mem[A];//read data da memória no endereço A
 
always @(posedge clk or negedge reset) begin//subida do clock ou descida do reset
    if(!reset) begin
        integer i;
        for(i=0; i<1023; i=i+1) begin//zera a memória
            mem[i] <= 32'b0;
        end
    
        end    
    else if(WE) begin//se o WE for 1, escreve na memória
        mem[A] <= WD;
    end
end



endmodule
