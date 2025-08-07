module EXT(
    input [5:0] di,
    output [7:0] doU,
    output [7:0] doS
);

//always @* 
//begin
//    // Extindere f?r? semn
//    doU = {1'b0,1'b0, di};

//    // Extindere cu semn
//    doS = {di[5], di[5], di};
//end
assign doU = {2'b0, di};
assign doS = {di[5],di[5], di};
    
endmodule
