module rpp8(
    input rst, clk, ld,
    input[7:0] d,
    output[7:0] q
    );
    
    reg[7:0] tmp;
    
    always@(posedge clk)
        if(rst)
            tmp <= {8'b0};
        else
        if(ld)
            tmp <= d;
            
     assign q = tmp;
endmodule
