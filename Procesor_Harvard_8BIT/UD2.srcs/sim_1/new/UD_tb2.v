`timescale 1ns / 1ps
module UD_tb2;
//definire intarzieri
parameter TCLK = 10;
parameter END_SIM_TIME = 12*TCLK;
//stimuli
reg [11:0] instructiune;
reg [7:0] md2Reg;
reg clk, rst;
reg selAw, selD, wR;
reg [1:0] selB, selAddrMI;
reg [4:0] opUAL;
//iesiri monitorizate
wire co, ov, z, coMI;
wire [7:0] addrMI, addrMD, reg2MD;
//instantiere componenta de test
UD2 DU (
   .instructiune(instructiune),
   .md2Reg(md2Reg),
   .clk(clk),
   .rst(rst),
   .selAw(selAw),
   .selD(selD),
   .wR(wR),
   .selB(selB),
   .selAddrMI(selAddrMI),
   .opUAL(opUAL),
   .co(co),
   .ov(ov),
   .z(z),
   .coMI(coMI),
   .addrMI(addrMI),
   .addrMD(addrMD),
   .reg2MD(reg2MD) 
);
//Verificare AND
initial
  begin 
   clk= 1'b1;
   rst=1'b1; // resetare continut registrii interni
  end 
initial
 begin
     instructiune= 12'd0;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b0;
     selB=2'b00;
     opUAL=5'b00000;
     selAddrMI=2'b00;
     rst=1'b1;
     md2Reg = 8'd15;
end
//initializare registru R0 cu val 3 -> ORI R0,R0,3  
initial
begin
 #(TCLK)
     instructiune= 12'b000_000_110001;
     selAw =1'b0;
     selD=1'b1;
     wR=1'b1;
     selB=2'b10;
     opUAL=5'b00001;
     selAddrMI=2'b01;
     rst=1'b0;
    end     
  
  
 initial
  begin
   #(2*TCLK)
     instructiune= 12'b000_111_000001;
     selAw =1'b0;
     selD=1'b1;
     wR=1'b1;
     selB=2'b10;
     opUAL=5'b00000;
     selAddrMI=2'b01;
      end
      
  initial
  begin
   #(3*TCLK)
     instructiune= 12'b000_001_000010;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b1;
     selB=2'b10;
     opUAL=5'b00010;
     selAddrMI=2'b01;

   end

initial
  begin
   #(4*TCLK)
     instructiune= 12'b000_010_000011;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b1;
     selB=2'b10;
     opUAL=5'b00010;
     selAddrMI=2'b01;
   end 
 initial
  begin
   #(5*TCLK)
     instructiune= 12'b001_010_011_100;
     selAw =1'b1;
     selD=1'b1;
     wR=1'b1;
     selB=2'b01;
     opUAL=5'b00010;
     selAddrMI=2'b01;
   end 
 initial
  begin
   #(6*TCLK)
     instructiune= 12'b000_011_001110;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b0;
     selB=2'b10;
     opUAL=5'b00010;
     selAddrMI=2'b01;
   end 
 initial
  begin
   #(7*TCLK)
     instructiune= 12'b011_100_000101;
     selAw =1'b0;
     selD=1'b1;
     wR=1'b1;
     selB=2'b10;
     opUAL=5'b00111;
     selAddrMI=2'b01;
   end 
 initial
  begin
   #(8*TCLK)
     instructiune= 12'b100_111_000010;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b0;
     selB=2'b01;
     opUAL=5'b00110;
     selAddrMI=2'b10;
   end 
 initial
  begin
   #(9*TCLK)
     instructiune= {3'b011, 3'b011, -6'sd1};
     selAw =1'b0;
     selD=1'b1;
     wR=1'b1;
     selB=2'b11;
     opUAL=5'b00010;
     selAddrMI=2'b01;
   end 
 initial
  begin
   #(10*TCLK)
     instructiune= 12'b000000000110;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b0;
     selB=2'b00;
     opUAL=5'b00000;
     selAddrMI=2'b11;
   end 
initial
  begin
   #(11*TCLK)
     instructiune= 12'b000000000011;
     selAw =1'b0;
     selD=1'b0;
     wR=1'b0;
     selB=2'b00;
     opUAL=5'b00000;
     selAddrMI=2'b11;
   end 
always  #(TCLK/2) clk <= ~clk;
initial #END_SIM_TIME $finish;
endmodule