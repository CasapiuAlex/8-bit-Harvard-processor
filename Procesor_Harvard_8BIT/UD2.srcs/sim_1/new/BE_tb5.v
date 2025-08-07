`timescale 1ns/1ps
module BE_tb5;

// perioada semnal ceas
localparam TCLK = 10;
localparam addrR_1 = 8'd51;
localparam addrR_2 = 8'd52;
localparam COD_SUB = 8'd5;
localparam addrW = 8'd63;
localparam DATA_R1 = 8'd9;
localparam DATA_R2 = 8'd12;
// registru baza
localparam R0 = 3'd0;
localparam R3 = 3'd3;
localparam R4 = 3'd4;
localparam R7 = 3'd7;

reg clk, rst;
reg [11:0] instructiune;
reg selAw, selD, wR;
reg [1:0] selB;
reg [4:0] opUAL;
reg [9:0] CTRL_INIT, CTRL_LW, CTRL_SUB, CTRL_SW;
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
#TCLK instructiune = {R0,R3,addrR_1};
#TCLK instructiune = {R0,R4,addrR_2};
#TCLK instructiune = {R3,R4,R7,COD_SUB};
#TCLK instructiune = {R0,R7,addrW};
end
// initializare semnale control
// cuvinte de comand?, compuse din valorile semnalelor de control
// selAw selD wR selB opUAL
initial begin
CTRL_INIT = 10'b0_____0_____0___00___00000
CTRL_LW = 10'b0_____0_____1___10___00010
CLTR_SUB = 10'b1_____1_____1___01___00110
CTRL_SW = 10'b0_____0_____0___10___00010
end

initial begin
selAW = CTRL_INIT[9];
selD = CTRL_INIT[8];
wR = CTRL_INIT[7];
selB = CTRL_INIT[6:5];
opUAL = CTRL_INIT[4:0];
#TCLK
selAW = CTRL_LW[9];
selD = CTRL_LW[8];
wR = CTRL_LW[7];
selB = CTRL_LW[6:5];
opUAL = CTRL_LW[4:0];
#TCLK
selAW = CTRL_LW[9];
selD = CTRL_LW[8];
wR = CTRL_LW[7];
selB = CTRL_LW[6:5];
opUAL = CTRL_LW[4:0];
#TCLK
selAW = CTRL_SUB[9];
selD = CTRL_SUB[8];
wR = CTRL_SUB[7];
selB = CTRL_SUB[6:5];
opUAL = CTRL_SUB[4:0];
#TCLK
selAW = CTRL_SW[9];
selD = CTRL_SW[8];
wR = CTRL_SW[7];
selB = CTRL_SW[6:5];
opUAL = CTRL_SW[4:0];

end
// data citita din Memoria de Date
initial begin
dInReg = DATA_R1;
#(2*TCLK) dInReg = DATA_R2;
end
endmodule