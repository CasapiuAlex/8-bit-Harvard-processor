module BE(
        input rst, clk,
        input[7:0] dInReg,
        input[11:0] instructiune,
        
        input selAw, selD, wR,
        input[1:0] selB,
        input[4:0] opUAL,
        
        output co, ov ,z,
        output[7:0] outUal, dOutReg, eticheta
    );
    
    wire[7:0] tmpUal, tmpD, tmpA, tmpQb, tmpExtU, tmpExtS, tmpB;
    wire[2:0] tmpAw;
    
    MUXAW MUXAW(
    .dIn0(instructiune[8:6]),
    .dIn1(instructiune[5:3]),
    .sel(selAw),
    .dOut(tmpAw)
    );
    
    MUXD MUXD(
    .dIn0(dInReg),
    .dIn1(tmpUal),
    .sel(selD),
    .dOut(tmpD)
    );
    
    FR FR(
        .aRA(instructiune[11:9]),
        .aRB(instructiune[8:6]),
        .aRW(tmpAw),
        .d(tmpD),
        .we(wR),
        .qA(tmpA),
        .qB(tmpQb),
        .rst(rst),
        .clk(clk)
    );
    
    EXT EXT(
        .di(instructiune[5:0]),
        .doU(tmpExtU),
        .doS(tmpExtS)
    );
    
    MUXB MUXB(
        .di0(8'b0),
        .di1(tmpQb),
        .di2(tmpExtU),
        .di3(tmpExtS),
        .sel(selB),
        .dOut(tmpB)    
    );
    
    
    UAL UAL(
        .A(tmpA),
        .B(tmpB),
        .opUAL(opUAL),
        .CO(co),
        .OV(ov),
        .Z(z),   
        .F(tmpUal)
    );
    
    
    assign dOutReg = tmpQb;
    assign eticheta = tmpExtU;
    assign outUal = tmpUal;

    
endmodule
