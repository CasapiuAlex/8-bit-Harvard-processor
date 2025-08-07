module BCA(
    input [7:0] eticheta, aJ,
    input[1:0] selAddr,
    input rst, clk,
    output co,
    output [7:0] outAddr
    );
    wire [7:0] tmpPC, tmpAddrInc, tmpAddrBr,  tmpAddr;
    wire tmpCoAddrInc, tmpCoAddrBr;
    
ADD8b ADDINC(
    .a(tmpPC),
    .b(8'b00000001),
    .s(tmpAddrInc),
    .co(tmpCoAddrInc)
    );
    
ADD8b ADDBR(
    .a(tmpPC),
    .b(eticheta),
    .s(tmpAddrBr),
    .co(tmpCoAddrBr)
    );
    
MUXADDR MUXADDR(
    .di0(8'b0),
    .di1(tmpAddrInc),
    .di2(tmpAddrBr),
    .di3(aJ),
    .sel(selAddr),
    .dOut(tmpAddr)        
    );
    
PC PC(
    .rst(rst),
    .clk(clk),
    .d(tmpAddr),
    .q(tmpPC)    
    );
    
assign outAddr = tmpPC;
assign co = tmpCoAddrInc | tmpCoAddrBr;    
    
endmodule
