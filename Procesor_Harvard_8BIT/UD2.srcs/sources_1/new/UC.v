
module UC(
    input [3:0] opcode,
    input [2:0] operatieUAL,
    input z,
    output reg selAw,
    output reg selD,
    output reg wR,
    output reg [1:0] selB,
    output reg [4:0] opUAL,
    output reg [1:0] selAddrMI,
    output reg wMD
);


localparam AND   = 13'b1_1_1_01_00000_01_0;
localparam OR    = 13'b1_1_1_01_00001_01_0;
localparam NOR   = 13'b1_1_1_01_01100_01_0;
localparam ADD   = 13'b1_1_1_01_00010_01_0;
localparam SUB   = 13'b1_1_1_01_00110_01_0;
localparam SLT   = 13'b1_1_1_01_10111_01_0;
localparam SLTU  = 13'b1_1_1_01_00111_01_0;
localparam ANDI  = 13'b0_1_1_10_00000_01_0;
localparam ORI   = 13'b0_1_1_10_00001_01_0;
localparam ADDI  = 13'b0_1_1_11_00010_01_0;
localparam ADDUI = 13'b0_1_1_10_00010_01_0;
localparam SLTI  = 13'b0_1_1_11_10111_01_0;
localparam SLTUI = 13'b0_1_1_10_00111_01_0;
localparam LW    = 13'b0_0_1_10_00010_01_0;
localparam SW    = 13'b0_0_0_10_00010_01_1;
localparam BEQ1  = 13'b0_0_0_01_00110_10_0;
localparam BEQ0  = 13'b0_0_0_01_00110_01_0;
localparam J     = 13'b0_0_0_00_00000_11_0;


always @(*) begin
   
    casex ({opcode, operatieUAL, z})
        8'b0000_001_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = AND;
        8'b0000_010_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = OR;
        8'b0000_011_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = NOR;
        8'b0000_100_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = ADD;
        8'b0000_101_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SUB;
        8'b0000_110_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SLT;
        8'b0000_111_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SLTU;
        8'b0001_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = ANDI;
        8'b0010_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = ORI;
        8'b0011_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = ADDI;
        8'b0100_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = ADDUI;
        8'b0101_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SLTI;
        8'b0110_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SLTUI;
        8'b0111_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = LW;
        8'b1000_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = SW;
        8'b1001_xxx_1: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = BEQ1;
        8'b1001_xxx_0: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = BEQ0;
        8'b1010_xxx_x: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = J;
        default: {selAw, selD, wR, selB, opUAL, selAddrMI, wMD} = 13'bx;
    endcase
end

endmodule
