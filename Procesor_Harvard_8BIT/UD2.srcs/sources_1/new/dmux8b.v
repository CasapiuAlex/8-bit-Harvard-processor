module dmux8b(
    input [2:0] sel,
    input di,
    output reg [7:0] dOut
    );
    
    always @(sel,di)
        case(sel)
        3'b000: dOut = {7'b0, di};
        3'b001: dOut = {6'b0, di, 1'b0};
        3'b010: dOut = {5'b0, di, 2'b0};
        3'b011: dOut = {4'b0, di, 3'b0};
        3'b100: dOut = {3'b0, di, 4'b0};
        3'b101: dOut = {2'b0, di, 5'b0};
        3'b110: dOut = {1'b0, di, 6'b0};
        3'b111: dOut = {di, 7'b0};
        default : dOut = 8'b0;
        endcase 
endmodule
