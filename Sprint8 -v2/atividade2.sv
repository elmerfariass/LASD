module decoder47(
input logic in[3:0], 
output logic out[6:0]);

always_comb begin
	case(in)
	4'h0: out= 7'h01;//x 000_0001
	4'h1: out= 7'h02;//x 000_0010
	4'h2: out= 7'h04;//x 000_0100
	4'h3: out= 7'h08;//x 000_1000
	4'h4: out= 7'h10;//x 001_0000
	4'h5: out= 7'h20;//x 010_0000
	4'h6: out= 7'h40;//x 100_0000
	default: out= 7'h00;

	endcase


end



endmodule



