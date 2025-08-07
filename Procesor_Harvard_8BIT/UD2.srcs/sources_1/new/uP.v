module uP(
    input [15:0] instructiune,
    input rst, clk,
    input [7:0] md2Reg,
    output co, ov, coMI, z, wMD,
    output [7:0] addrMI, addrMD, reg2MD
    );
wire tmpAw, tmpD, tmpWR,tmpZ;
wire [1:0]  tmpSelB,tmpSelAddrMI;
wire [4:0] tmpOpUAL; 
UC UC(
    .opcode(instructiune[15:12]),
    .operatieUAL(instructiune[2:0]),
    .wMD(wMD),
    .selAw(tmpAw),
    .selD(tmpD),
    .wR(tmpWR),
    .selB(tmpSelB),
    .opUAL(tmpOpUAL),
    .selAddrMI(tmpSelAddrMI),
    .z(tmpZ)
 );

UD2 UD(
    .instructiune(instructiune[11:0]),
    .md2Reg(md2Reg),
    .rst(rst),
    .clk(clk),
    .addrMI(addrMI),
    .addrMD(addrMD),
    .reg2MD(reg2MD),
    .co(co),
    .ov(ov),
    .coMI(coMI),  
    .selAw(tmpAw),
    .selD(tmpD),
    .wR(tmpWR),
    .selB(tmpSelB),
    .opUAL(tmpOpUAL),
    .selAddrMI(tmpSelAddrMI),
    .z(tmpZ)

);
assign z = tmpZ;
endmodule
