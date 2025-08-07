module UAL(
    input[7:0] A,B ,
    input[4:0] opUAL,
    output CO, OV, Z,
    output[7:0] F   
    );
     wire[7:0] tmpSet, tmpSgn, tmpF ;
     wire[8:0]  tmpC;
     wire tmpOV;

     
     generate
        genvar i;
        for(i=0; i < 8 ; i = i+1) 
        begin : gen
            ual1b U1(
                .a ( A[i]),
                .b (B[i]),
                .selOp(opUAL[1:0]),
                .inva(opUAL[3]),
                .ci(tmpC[i]),
                .invb(opUAL[2]),
                .set(tmpSet[i]),
                .f(tmpF[i]),
                .sgn(tmpSgn[i]),
                .co(tmpC[i+1])
                                           
             );
             
        end 
     endgenerate
     
     assign F = tmpF;     
     assign Z = ~| tmpF;
     assign tmpC[0] = opUAL[2];
     assign tmpSet[0]= opUAL[4] ? tmpOV^tmpSgn[7] : ~tmpC[8];
     assign tmpOV = tmpC[7] ^ tmpC[8];
     assign OV = tmpOV;
     assign tmpSet[7:1] = 7'b0;
     assign CO = tmpC[8];

     
endmodule
