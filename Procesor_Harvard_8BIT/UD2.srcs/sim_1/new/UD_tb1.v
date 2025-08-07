`timescale 1ns / 1ps

module UD_tb1;
////////
// perioada semnal ceas
localparam TCLK = 10;
localparam DATA= 8'd49;
// registru baza
localparam R0 = 3'd0;
localparam R7 = 3'd7;
localparam COD_ORI = 6'd49;
localparam COD_ANDI = 6'd1;
////////
reg clk, rst;
reg [11:0] instructiune;
reg selAw, selD, wR;
reg [1:0] selB, selAddrMI;
reg [4:0] opUAL;
reg [11:0] CTRL_INIT, CTRL_ORI, CTRL_ANDI;
reg [7:0] md2Reg;

wire co, ov, z, coMI;
wire[7:0] addrMI, addrMD, reg2MD;

UD2 DUT(
    .rst(rst),
    .clk(clk),
    .selAddrMI(selAddrMI),
    .selAw(selAw),
    .selD(selD),
    .wR(wR),
    .selB(selB),
    .opUAL(opUAL),
    .md2Reg(md2Reg),
    .co(co),
    .ov(ov),
    .z(z),
    .coMI(coMI),
    .addrMI(addrMI),
    .addrMD(addrMD),
    .reg2MD(reg2MD),
    .instructiune(instructiune)
);

// cuvinte de comand?, compuse din valorile semnalelor de control
//           selAw selD wR selB opUAL selAddrMI
initial begin
CTRL_INIT = 12'b0_____0_____0___00___00000__00;
CTRL_ORI = 12'b0_____1_____1___10___00001__01;
CTRL_ANDI = 12'b0_____1_____1___10___00000__01;
end

initial #(3*TCLK) $finish;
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
#TCLK instructiune = {R0,R0,COD_ORI};
#TCLK instructiune = {R0,R7,COD_ANDI};
end

initial begin
selAw = CTRL_INIT[11];
selD = CTRL_INIT[10];
wR = CTRL_INIT[9];
selB = CTRL_INIT[8:7];
opUAL = CTRL_INIT[6:2];
selAddrMI= CTRL_INIT[1:0];
#TCLK
selAw = CTRL_ORI[11];
selD = CTRL_ORI[10];
wR = CTRL_ORI[9];
selB = CTRL_ORI[8:7];
opUAL = CTRL_ORI[6:2];
selAddrMI= CTRL_ORI[1:0];
#TCLK
selAw = CTRL_ANDI[11];
selD = CTRL_ANDI[10];
wR = CTRL_ANDI[9];
selB = CTRL_ANDI[8:7];
opUAL = CTRL_ANDI[6:2];
selAddrMI= CTRL_ANDI[1:0];

end
// data citita din Memoria de Date
initial begin
md2Reg = DATA;
///adauga
end
endmodule

