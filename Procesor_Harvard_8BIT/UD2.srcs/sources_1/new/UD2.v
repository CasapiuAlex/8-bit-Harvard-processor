module UD2(
    input selAw, selD, wR, clk, rst,
    input[1:0] selB, selAddrMI,
    input[4:0] opUAL,
    input[7:0] md2Reg,
    input[11:0] instructiune,
    output co, ov, z, coMI,
    output[7:0] addrMI, addrMD, reg2MD

    );
    
    wire[7:0] tmpEticheta;
    
    BE BE(
        .instructiune(instructiune),
        .dInReg(md2Reg),
        .clk(clk),
        .rst(rst),
        .co(co),
        .ov(ov),
        .z(z),
        .eticheta(tmpEticheta),
        .outUal(addrMD),
        .dOutReg(reg2MD),
        .selAw(selAw),
        .selD(selD),
        .wR(wR),
        .selB(selB),
        .opUAL(opUAL) 
    );
    
    BCA BCA(
        .aJ(instructiune[7:0]),
        .eticheta(tmpEticheta),
        .clk(clk),
        .rst(rst),
        .outAddr(addrMI),
        .co(coMI),
        .selAddr(selAddrMI)
    );
endmodule
