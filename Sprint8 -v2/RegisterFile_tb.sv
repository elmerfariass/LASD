module RegisterFile_tb;
//sinais
		logic clk;       // Clock
      logic rst;       // Reset
      logic we3;       // Write Enable
      logic [31:0] wd3;       // Write Dat;
      logic [4:0]  wa3;       // Write Address
      logic [4:0]  ra1;   		// Read Address 1
      logic [4:0]  ra2;       // Read Address 2	
		logic [31:0] rd2;       // Read Data 2 
		logic [31:0] rd1;       // Read Data 1

RegisterFile tb(.clk(clk),.we3(we3),.wa3(wa3),.ra1(ra1),.ra2(ra2),.wd3(wd3),.rst(rst),.rd1(rd1),.rd2(rd2));

initial begin
we3=1'b0;
wa3[0]=1'b0;
clk=1'b0;
rd2= 32'b0;

#5 we3=1'b1;
#5 wa3[0]=1'b1; wd3[32:0]= 5'hABCDEF;
#5 clk=1'b1;
#5
if(rd2==5'hABCDEF)
	$display("teste de registrador= Sucesso");
 
end

endmodule 