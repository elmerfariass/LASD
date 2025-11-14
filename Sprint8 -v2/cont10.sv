module cont10(
input logic clk, rst,
output logic [3:0]cont);

always_ff@(posedge clk )begin

	if(rst)
		cont<=4'h0;                            
	else if (cont==4'h9)
		cont<=4'h0;
	else
		cont<=cont+1;
            
end


endmodule  