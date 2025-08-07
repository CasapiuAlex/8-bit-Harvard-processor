module ual1b(
    input[1:0] selOp,
    input ci, a, inva, b, invb, set,
    output co, sgn, f
    );
    wire tmpAndNor, tmpOr, tmpA, tmpB, tmpAddSub;
    mux4 mux4(
          .dIn0(tmpAndNor),
          .dIn1(tmpOr),
          .dIn2(tmpAddSub),
          .dIn3(set),
          .dOut(f),
          .sel(selOp)
    );
    add1b add1b(
        .a(tmpA),
        .b(tmpB),
        .ci(ci),
        .co(co),
        .s(tmpAddSub)
    );
    
   assign tmpA = a ^ inva;
   assign tmpB = b ^ invb;
   assign tmpAndNor = tmpA & tmpB;
   assign tmpOr  = tmpA | tmpB;
   assign sgn = tmpAddSub;
   
    
endmodule
