`timescale 1ns/1ps
module BE_tb2;

// perioada semnal ceas
localparam TCLK = 10;
// valoare imediata
localparam VALOARE = 6'd30;
// adresa citire Memorie Date
localparam addrR = 6'd51;
// adresa scriere Memorie Date
localparam addrW = 6'd63;
// valoare initializare registru sursa
localparam DATA = 8'd250;//-
// registru baza
localparam R0 = 3'd0;
// registru sursa
localparam R1 = 3'd1;
// registru destinatie
localparam R6 = 3'd7;

reg clk, rst;
reg [11:0] instructiune;
reg selAw, selD, wR;
reg [1:0] selB;
reg [4:0] opUAL;
reg [9:0] CTRL_INIT, CTRL_LW, CTRL_ADDUI, CTRL_SW;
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
CTRL_ADDUI = 10'b0_____1_____1___10___00010;
CTRL_SW = 10'b0_____0_____0___10___00010;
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
 #TCLK instructiune = {R0,R1,addrR};
 #TCLK instructiune = {R1,R6,VALOARE};
 #TCLK instructiune = {R0,R6,addrW};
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
selAw = CTRL_ADDUI[9];
selD = CTRL_ADDUI[8];
wR = CTRL_ADDUI[7];
selB = CTRL_ADDUI[6:5];
opUAL = CTRL_ADDUI[4:0];
#TCLK
selAw = CTRL_SW[9];
selD = CTRL_SW[8];
wR = CTRL_SW[7];
selB = CTRL_SW[6:5];
opUAL = CTRL_SW[4:0];
end
// data citita din Memoria de Date
initial begin
dInReg = DATA;
end
endmodule