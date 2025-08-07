`timescale 1ns/1ps
module BE_tb6;

// perioada semnal ceas
localparam TCLK = 10;
localparam addrR_1 = 6'd51;
localparam addrR_2 = 6'd52;
localparam COD_SUB = 3'd6;
localparam addrW = 6'd63;
localparam DATA_R1 = 8'd12;
localparam DATA_R2 = 8'd9;
// registru baza
localparam R0 = 3'd0;
localparam R1 = 3'd1;
localparam R2 = 3'd2;
localparam R6 = 3'd110;
localparam R7 = 3'd7;

reg clk, rst;
reg [11:0] instructiune;
reg selAw, selD, wR;
reg [1:0] selB;
reg [4:0] opUAL;
reg [9:0] CTRL_INIT, CTRL_LW, CTRL_SLT, CTRL_SW;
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
CTRL_INIT = 10'b0_____0_____0___00___00000;
CTRL_LW = 10'b0_____0_____1___10___00010;
CTRL_SLT = 10'b1_____1_____1___01___10111;
CTRL_SW = 10'b0_____0_____0___10___00010;
end

// finalizare simulare
initial #(5*TCLK) $finish;
// generare semnal ceas
initial 
  begin
     clk=1'b0;
     rst=1'b1;// se reseteaza 
   end
initial clk = 1'b1;
always #(TCLK/2) clk <= ~ clk;
initial #10 rst=1'b0;

initial begin
instructiune = 12'b0;
#TCLK instructiune = {R0,R1,addrR_1};
#TCLK instructiune = {R1,R2,addrR_2};
#TCLK instructiune = {R1,R2,R6,COD_SUB};
#TCLK instructiune = {R0,R7,addrW};
end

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
selAw = CTRL_SLT[9];
selD = CTRL_SLT[8];
wR = CTRL_SLT[7];
selB = CTRL_SLT[6:5];
opUAL = CTRL_SLT[4:0];
#TCLK
selAw = CTRL_SW[9];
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