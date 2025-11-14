module Mux21 #(parameter WITDH=32)(
input logic [WITDH-1:0]in_a,
input logic[WITDH-1:0]in_b,
input logic sel,
output logic [WITDH-1:0]out
);

always@(*) begin
	case(sel)
		1'b0: out=in_a;
		1'b1: out=in_b;
		
	endcase

end


endmodule