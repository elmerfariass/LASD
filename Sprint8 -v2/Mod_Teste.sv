`default_nettype none //Comando para desabilitar declaração automática de wires
module Mod_Teste (
//Clocks
input   CLOCK_27, CLOCK_50, 
//Chaves e Botoes 
input  [3:0]  KEY, 
input  [17:0]  SW, 
//Displays de 7 seg e LEDs 
output  [0:6]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7, 
output  [8:0]  LEDG, 
output  [17:0]  LEDR, 
//Serial 
output   UART_TXD, 
input   UART_RXD, 
inout  [7:0]  LCD_DATA, 
output   LCD_ON, LCD_BLON, LCD_RW, LCD_EN, LCD_RS, 
//GPIO 
inout  [35:0]  GPIO_0, GPIO_1 
); 
assign GPIO_1  = 36'hzzzzzzzzz; 
assign GPIO_0  = 36'hzzzzzzzzz;  
assign LCD_ON  = 1'b1; 
assign LCD_BLON  = 1'b1; 
wire  [7:0]  w_d0x0, w_d0x1, w_d0x2, w_d0x3, w_d0x4, w_d0x5,  
         w_d1x0, w_d1x1, w_d1x2, w_d1x3, w_d1x4, w_d1x5; 
LCD_TEST MyLCD (  
 .iCLK  ( CLOCK_50 ), 
 .iRST_N ( KEY[0] ), 
.d0x0(w_d0x0),.d0x1(w_d0x1),.d0x2(w_d0x2),.d0x3(w_d0x3),.d0x4(w_d0x4),.d0x5(w_d0x5), 
.d1x0(w_d1x0),.d1x1(w_d1x1),.d1x2(w_d1x2),.d1x3(w_d1x3),.d1x4(w_d1x4),.d1x5(w_d1x5), 
 .LCD_DATA( LCD_DATA ), 
 .LCD_RW  ( LCD_RW ), 
 .LCD_EN  ( LCD_EN ), 
 .LCD_RS  ( LCD_RS )   
); 

	logic w_ULASrc;// Control unit
	logic w_RegWrite;// Control unit
	logic [2:0]w_ULAControl;// Control unit
	logic [31:0] w_PCp4;// PC+4
	logic [31:0] w_PC;// PC
	logic [31:0] w_Imm;// Immediate for mux
	logic [31:0] w_rd1SrcA;// Register file 1
	logic [31:0] w_rd2;// Register file 2
	logic [31:0] w_SrcB ;// resultado do mux para a entrada B da ULA
	logic [31:0] w_ULAResult;// resultado da ULA
	logic [31:0] w_Inst;// Instruction memory
	logic [1:0]w_ImmSrc;// Control unit
	logic w_MemWrite;// Control unit
	logic w_ResultSrc;// Control unit
	logic [31:0] w_Wd3;// Write data for register file
	logic [31:0] w_MImm; // mux para a extensão de sinal  ou [11:0]
	logic [31:0] w_RData;// Data read from memory
	logic w_Branch;// Control unit
	logic w_Zero; //flag zero
	logic [31:0] w_ImmPC;// Immediate for PCOU SAO 8BITS ou 32?
	logic [31:0] w_PCn;// New PC OU SAO 8 BITS ou 32?
	logic w_PCSrc;// Control unit bit de seleção para a entrada do PC
	logic [31:0]w_DataIn;// Data in for parallel in
	logic [31:0]w_DataOut;// Data out for parallel out
	logic [31:0]w_RegData;// Data for register file
	///esses wires do datain e dataout são 32 ou 8?  



RegisterFile u0(.clk(KEY[1]),.we3(w_RegWrite),.wa3(w_Inst[11:7])
	,.ra1(w_Inst[19:15]),.ra2(w_Inst[24:20]),.wd3(w_Wd3)
	,.rst(KEY[0]),.rd1(w_rd1SrcA),.rd2(w_rd2)
	,.x0(),.x1(w_d0x1),.x2(w_d0x2),.x3(w_d0x3),.x4()
	,.x5(),.x6(w_d1x2),.x7(w_d1x3)	
	);

	ULA u1 (.SrcA(w_rd1SrcA), .SrcB(w_SrcB), .ULAControl(w_ULAControl[2:0]),
	 .ULAResult(w_ULAResult), .Z(w_Zero));//ULA

	Mux21 u2(.in_a(w_rd2),.in_b(w_Imm),.sel(w_ULASrc),.out(w_SrcB));//Mux de seleção de entrada da ULA

	ControlUnit u3(.Op(w_Inst[6:0]),.Funct3(w_Inst[14:12])
	,.Funct7(w_Inst[31:25]),.RegWrite(w_RegWrite),.ULASrc(w_ULASrc)
	,.ULAControl(w_ULAControl[2:0]),.ImmSrc(w_ImmSrc),.MemWrite(w_MemWrite)
	,.ResultSrc(w_ResultSrc),.Branch(w_Branch));//funciona

	ExtensorSinal u4 (.imm(w_MImm),.extended(w_Imm));

	PC u5(.clk(KEY[1]),.rst(KEY[0]),.PCin(w_PCn),.PC(w_PC));
	
	Pc4 u6(.w_pc(w_PC),.PCp4(w_PCp4));
	
	//InstructionMemory u7(.A(w_PC),.RD(w_Inst));
	InstructionMemory u7(.A(w_PC),.RD(w_Inst));	
	
	Mux21 u8(.in_a(w_ULAResult),.in_b(w_RData),.sel(w_ResultSrc),.out(w_Wd3));//Mux de seleção de entrada do registrador de destino

	Mux41 u9(.in_a({w_Inst[31],w_Inst[31:20]}),
	.in_b({w_Inst[31],w_Inst[31:25],w_Inst[11:7]}),
	.in_c({w_Inst[7],w_Inst[30:25],w_Inst[11:8],1'b0}),
	.sel(w_ImmSrc),.out(w_MImm));//Mux de seleção para a extensão de sinal///25 ou 24?

	memory u10(.clk(KEY[1]),.reset(KEY[0]),
	.A(w_ULAResult),.WD(w_rd2),.WE(w_MemWrite),.RD(w_RData));// memória de dados
	
	andi u11 (.in_a(w_Branch), .in_b(w_Zero), .out(w_PCSrc));// calcula o endereço de desvio
	//assign w_PCSrc= w_Branch & w_Zero;
	
	Mux21 u12(.in_a(w_PCp4),.in_b(w_ImmPC),.sel(w_PCSrc),.out(w_PCn));//Mux de seleção para a entrada do PC

	AdderImm u13(.pc(w_PC),.imm(w_Imm),.branch_addr(w_ImmPC));// calcula o endereço de desvio funciona

	decoder47 hex0 (.in(w_Inst[3:0]),.out(HEX0));
	decoder47 hex1 (.in(w_Inst[7:4]),.out(HEX1));
	decoder47 hex2 (.in(w_Inst[11:8]),.out(HEX2));
	decoder47 hex3 (.in(w_Inst[15:12]),.out(HEX3));
	decoder47 hex4 (.in(w_Inst[19:16]),.out(HEX4));
	decoder47 hex5 (.in(w_Inst[23:20]),.out(HEX5));
	decoder47 hex6 (.in(w_Inst[27:24]),.out(HEX6));
	decoder47 hex7 (.in(w_Inst[31:28]),.out(HEX7));
	//{w_Inst[31],w_Inst[31:25],w_Inst[11:7]}
	
	Parallel_IN u14(.address(w_ULAResult),.mem_data(w_RData),
	.data_in(w_DataIn),.RegData(w_RegData));//entrada paralela

	Parallel_out u15(.clk(KEY[1]),.rst(KEY[0]),.en(w_MemWrite),
	.address(w_ULAResult),.RegData(w_rd2),.data_out(w_DataOut));//saida paralela
	
	//assign {w_d1x1, w_d1x2}	= {w_Inst[31],w_Inst[31:20]};
	
	



	
assign w_d0x0= w_PCn;	
assign w_d1x0= w_ImmPC;
assign w_d1x1= w_PCp4;
//assign w_d1x2= w_Branch;

//assign w_d0x1=x0;
//SOMADOR TA CERTO

assign LEDR[9] = w_RegWrite;
assign LEDR[8] = w_ImmSrc[1];
assign LEDR[7] = w_ImmSrc[0];
assign LEDR[6] = w_ULASrc;
assign LEDR[5] = w_ULAControl[2];
assign LEDR[4] = w_ULAControl[1];
assign LEDR[3] = w_ULAControl[0];
assign LEDG[2] = w_MemWrite;
assign LEDG[1] = w_ResultSrc;
assign LEDG[0] = w_Branch;
assign LEDR[0]= w_Zero;
assign w_d1x4[7:0] = w_ULAResult;
assign w_d0x4[7:0] = w_PC;

endmodule 








/*
	RegisterFile u0(.clk(KEY[1]),.we3(w_RegWrite),.wa3(w_Inst[11:7]),.ra1(w_Inst[19:15]),.ra2(w_Inst[24:20]),.wd3(w_ULAResult)
	,.rst(KEY[0]),.rd1(w_rd1SrcA),.rd2(w_rd2)
	,.x0(w_d0x0),.x1(w_d0x1),.x2(w_d0x2),.x3(w_d0x3),.x4(w_d1x0),.x5(w_d1x1),.x6(w_d1x2),.x7(w_d1x3)	
	);

	ULA u1 (.SrcA(w_rd1SrcA), .SrcB(w_SrcB), .ULAControl(w_ULAControl[2:0]), .ULAResult(w_ULAResult), .Z());

	Mux21 u2(.in_a(w_rd2),.in_b(w_Imm),.sel(w_ULASrc),.out(w_SrcB));

	ControlUnit u3(.Op(w_Inst[6:0]),.Funct3(w_Inst[14:12]),
	.Funct7(w_Inst[31:25]),.RegWrite(w_RegWrite),.ULASrc(w_ULASrc),.ULAControl(w_ULAControl[2:0]));

	ExtensorSinal u4 (.imm(w_Inst[31:20]),.extended(w_Imm));

	PC u5(.clk(KEY[1]),.rst(KEY[0]),.PCin(w_PCp4),.PC(w_PC));
	
	Pc4 u6(.w_pc(w_PC),.PCp4(w_PCp4));
	
	//InstructionMemory u7(.A(w_PC),.RD(w_Inst));
	InstructionMemory u7(.A(w_PC),.RD(w_Inst));
	
	decoder47 hex0 (.in(w_Inst[3:0]),.out(HEX0));
	decoder47 hex1 (.in(w_Inst[7:4]),.out(HEX1));
	decoder47 hex2 (.in(w_Inst[11:8]),.out(HEX2));
	decoder47 hex3 (.in(w_Inst[15:12]),.out(HEX3));
	decoder47 hex4 (.in(w_Inst[19:16]),.out(HEX4));
	decoder47 hex5 (.in(w_Inst[23:20]),.out(HEX5));
	decoder47 hex6 (.in(w_Inst[27:24]),.out(HEX6));
	decoder47 hex7 (.in(w_Inst[31:28]),.out(HEX7));
	
assign LEDR[4] = w_RegWrite;
assign LEDR[3] = w_ULASrc;
assign LEDR[2] = w_ULAControl[0];
assign LEDR[1] = w_ULAControl[1];
assign LEDR[0] = w_ULAControl[2];

assign w_d1x4[7:0] = w_ULAResult;

assign w_d0x4[7:0] = w_PC;
*/
 /*
//mux21 u1(.in(SW[17:0]),.ledr(LEDR[17:0]), .ledg(LEDG[8:0]));

//logic clkcont;//clk do contador

//assign LEDG[1]= clkcont;

//logic [3:0]inHexa;//saida do cont10 e entrada do decodificador 



//div_freq u3 (.clk(CLOCK_50),.newclk(clkcont));

//cont10 u4(.clk(clkcont),.rst(~KEY[1]),.cont(inHexa));

decoder47 u2(.in(SW[3:0]),.out(HEX0[0:6]));
decoder47 u6(.in(SW[7:4]),.out(HEX1[0:6]));


RegisterFile u5(.clk(KEY[1]),.we3(1'b1),.wa3(SW[16:14]),
.ra1(SW[13:11]),.ra2(3'b010),.wd3(SW[7:0]),.rst(KEY[2]),
.rd1(w_rd1SrcA[31:0]),.rd2(w_rd2[31:0]));

assign LEDG[8]= ~KEY[1];


ULA u7 (.SrcA(w_rd1SrcA), .SrcB(w_Srcb), .ULAControl(SW[10:8]), .ULAResult(w_ULAResultWd3), .Z(LEDG[0]));

Mux21 u8(.in_a(w_rd2[31:0]),.in_b(8'h07),.sel(SW[17]),.out(w_Srcb[31:0]));

logic [31:0] w_ULAResultWd3;
logic [31:0] w_rd2;
logic [31:0] w_Srcb;
logic [31:0] w_rd1SrcA;

assign w_d0x0[7:0]=  w_rd1SrcA;
assign w_d1x1[7:0]= w_Srcb;
assign w_d1x0[7:0]= w_rd2;
assign w_d0x4[7:0]=w_ULAResultWd3;

*/
