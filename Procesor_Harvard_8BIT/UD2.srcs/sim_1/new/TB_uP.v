`timescale 1ns / 1ps
module TB_uP;
// perioada semnal ceas
localparam TCLK = 10;
localparam DATA1= 8'd1;
localparam DATA2= 8'd2;
// registru baza
localparam R0 = 3'd0;
localparam R7 = 3'd7;
localparam R1 = 3'd1;
localparam R2 = 3'd2;
localparam R3 = 3'd3;
localparam R4 = 3'd4;
localparam COD_ORI = 6'd49;
localparam COD_ANDI = 6'd1;
localparam COD_LW1 = 6'd2;
localparam COD_LW2 = 6'd3;
localparam COD_ADD = 3'd4;
localparam COD_SW = 6'd14;
localparam COD_SLTUI = 6'd5;
localparam COD_BEQ = 6'd2;
localparam COD_ADDI = 6'd63;
localparam COD_J6 = 12'd6;
localparam COD_J3 = 12'd3;

localparam OPCODE_ORI = 4'b0010;
localparam OPCODE_ANDI = 4'b0001;
localparam OPCODE_LW = 4'b0111;
localparam OPCODE_ADD = 4'b0000;
localparam OPCODE_SW = 4'b1000;
localparam OPCODE_SLTUI = 4'b0110;
localparam OPCODE_BEQ = 4'b1001;
localparam OPCODE_ADDI =4'b0011;
localparam OPCODE_J = 4'b1010;
////////
reg clk, rst;
reg [15:0] instructiune;
reg [7:0] md2Reg;


wire co, ov, z, coMI, wMD;
wire[7:0] addrMI, addrMD, reg2MD;

uP DUT(
    .rst(rst),
    .clk(clk),
    .instructiune(instructiune),
    .md2Reg(md2Reg),
    .wMD(wMD),
    .co(co),
    .ov(ov),
    .z(z),
    .coMI(coMI),
    .addrMD(addrMD),
    .reg2MD(reg2MD),
    .addrMI(addrMI)
);


initial #(12*TCLK) $finish;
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
instructiune = 16'b0;
#TCLK instructiune = {OPCODE_ORI,R0,R0,COD_ORI};
#TCLK instructiune = {OPCODE_ANDI,R0,R7,COD_ANDI};
#TCLK instructiune = {OPCODE_LW,R0,R1,COD_LW1};
#TCLK instructiune = {OPCODE_LW,R0,R2,COD_LW2};
#TCLK instructiune = {OPCODE_ADD,R1,R2,R3,COD_ADD};
#TCLK instructiune = {OPCODE_SW,R0,R3,COD_SW};
#TCLK instructiune = {OPCODE_SLTUI,R3,R4,COD_SLTUI};
#TCLK instructiune = {OPCODE_BEQ,R4,R7,COD_BEQ};
#TCLK instructiune = {OPCODE_ADDI,R3,R3,COD_ADDI};
#TCLK instructiune = {OPCODE_J,COD_J6};
#TCLK instructiune = {OPCODE_J,COD_J3};

end


// data citita din Memoria de Date
initial begin
#(3*TCLK) md2Reg = DATA1;
#TCLK md2Reg = DATA2;
///adauga
end
endmodule



