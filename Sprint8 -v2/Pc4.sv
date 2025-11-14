module Pc4 #( parameter WIDTH=32)(
		input [WIDTH-1:0]w_pc,
		output [WIDTH-1:0]PCp4
);

assign PCp4= w_pc + 3'h4;
endmodule