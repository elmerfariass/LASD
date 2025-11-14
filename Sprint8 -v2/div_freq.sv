module div_freq(
input logic clk,
output logic newclk);


logic [25:0]cont ;

always_ff@(posedge clk)begin
	if(cont==25_000_000)begin
	
	newclk = ~newclk;
	cont=0;
	
	end 
	
	else
	cont= cont+1;
end

endmodule 