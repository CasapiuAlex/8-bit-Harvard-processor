`timescale 1ns/1ps
module BE_tb4;

// perioada semnal ceas
localparam TCLK = 10;
// valoare imediata
localparam VALOARE = 6'd25;
// adresa citire Memorie Date
localparam addrW1 = 6'd51;
// adresa scriere Memorie Date
localparam addrW2 = 6'd52;
// valoare initializare registru sursa
localparam DATA_R1 = 8'd9;//-
localparam DATA_R2 = 8'd2;//-
// registru baza
localparam R0 = 3'd0;
// registru sursa
localparam R4 = 3'd4;
// registru destinatie
localparam R5 = 3'd5;
localparam R1 = 3'd1;

reg clk, rst;
reg [11:0] instructiune;
reg selAw, selD, wR;
reg [1:0] selB;
reg [4:0] opUAL;
reg [9:0] CTRL_INIT, CTRL_LW, CTRL_BEQ, CTRL_SW;
reg [7:0] dInReg;

wire co;
wire[7:0] outUal, dOutReg;

BE DUT(
    .rst(rst),
    .clk(clk),
    .dInReg(dInReg),
    .selAw(selAw),
    .selD(selD),
    .wR(wR),
    .selB(selB),
    .opUAL(opUAL),
    .co(co),
    .outUal(outUal),
    .dOutReg(dOutReg),
    .instructiune(instructiune)
);

// cuvinte de comand?, compuse din valorile semnalelor de control
//           selAw selD wR selB opUAL
initial begin
CTRL_INIT = 10'b0___0___0___00_00000;
CTRL_LW = 10'b0_____0_____1___10___00010;
CTRL_BEQ = 10'b0_____0_____0___01___00110;
end


// finalizare simulare
initial #(4*TCLK) $finish;
// generare semnal ceas
initial 
  begin
     clk=1'b0;
     rst=1'b1;// se reseteaza 
   end
initial clk = 1'b1;
always #(TCLK/2) clk <= ~ clk;
initial #10 rst=1'b0;
// initializare instructiune
initial begin
 instructiune = 12'b0;
 #TCLK instructiune = {R0,R4,addrW1};
 #TCLK instructiune = {R1,R5,addrW2};
 #TCLK instructiune = {R4,R5,VALOARE};
end
// initializare semnale control
initial begin
selAw = CTRL_INIT[9];
selD = CTRL_INIT[8];
wR = CTRL_INIT[7];
selB = CTRL_INIT[6:5];
opUAL = CTRL_INIT[4:0];
#TCLK
selAw = CTRL_LW[9];
selD = CTRL_LW[8];
wR = CTRL_LW[7];
selB = CTRL_LW[6:5];
opUAL = CTRL_LW[4:0];
#TCLK
selAw = CTRL_LW[9];
selD = CTRL_LW[8];
wR = CTRL_LW[7];
selB = CTRL_LW[6:5];
opUAL = CTRL_LW[4:0];
#TCLK
selAw = CTRL_BEQ[9];
selD = CTRL_BEQ[8];
wR = CTRL_BEQ[7];
selB = CTRL_BEQ[6:5];
opUAL = CTRL_BEQ[4:0];
end
// data citita din Memoria de Date
initial begin
dInReg = DATA_R1;
#(2*TCLK) dInReg = DATA_R2; 
end
endmodule