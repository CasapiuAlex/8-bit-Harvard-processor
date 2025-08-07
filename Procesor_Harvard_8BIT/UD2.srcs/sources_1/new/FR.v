module FR(
    input[7:0] d,
    input[2:0] aRW, aRA, aRB,
    input rst, clk, we,
    output[7:0] qA, qB
    );
    
    wire[7:0] tmpD[7:0];
    wire[7:0] tmpLd;
    

        dmux8b U1(
            .sel (aRW),
            .di (we),
            .dOut(tmpLd)                                         
           );            

     generate
        genvar i;
        for(i=0; i < 8 ; i = i+1) 
        begin : rpp
            rpp8 rpp8(
                .ld (tmpLd[i]),
                .clk (clk),
                .rst(rst),
                .d(d),
                .q(tmpD[i])                                          
             );            
        end 
     endgenerate
     

         mux8b M0(
            .di0 (tmpD[0]),
            .di1 (tmpD[1]),
            .di2 (tmpD[2]),
            .di3 (tmpD[3]),
            .di4 (tmpD[4]),
            .di5 (tmpD[5]),
            .di6 (tmpD[6]),
            .di7 (tmpD[7]),
            .sel(aRA),
            .dOut(qA)                                       
           );       
           
           mux8b M1(
            .di0 (tmpD[0]),
            .di1 (tmpD[1]),
            .di2 (tmpD[2]),
            .di3 (tmpD[3]),
            .di4 (tmpD[4]),
            .di5 (tmpD[5]),
            .di6 (tmpD[6]),
            .di7 (tmpD[7]),
            .sel(aRB),
            .dOut(qB)                                       
           );        

     

endmodule
