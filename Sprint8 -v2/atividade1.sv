
assign HEX0[0:6]= SW[6:0]; //nivel baixo ativo

decoder47 u1(.in(SW[11:8]), .out(HEX0[0:6]));

endmodule
