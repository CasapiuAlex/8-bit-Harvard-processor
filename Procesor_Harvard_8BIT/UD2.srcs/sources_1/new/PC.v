module PC(
    input rst, clk,
    input[7:0] d,
    output[7:0] q
    );

    reg[7:0] tmp;

    always@(posedge clk)
        if(rst)
            tmp <= {8'b0};
        else
            tmp <= d;

     assign q = tmp;
endmodule