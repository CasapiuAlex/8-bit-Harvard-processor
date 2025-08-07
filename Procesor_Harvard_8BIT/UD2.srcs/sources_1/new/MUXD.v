module MUXD(
    input sel,	       // intrare selectie 
	input[7:0] dIn0, dIn1,	       // intrari date 
	output reg[7:0] dOut
	);	       // iesire date   

//comportament

  always @(sel , dIn0 , dIn1)

    case(sel)                           
      1'b0:      dOut = dIn0;        
      1'b1:      dOut = dIn1;
      default :  dOut = 8'b0;        
   endcase
endmodule
