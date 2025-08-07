`timescale 1ns / 1ps
module TB_UC;

//intrari in circuitul testat
reg [3:0] opcode;
reg [2:0] operatieUAL;
reg z;

//iesiri din circuitul de test
wire selAw, selD, wR, wMD;
wire [1:0] selB;
wire [4:0] opUAL;
wire [1:0] selAddrMI;
 
//instantiere componenta testata
UC DUT(
    .opcode(opcode),
    .operatieUAL(operatieUAL),
    .z(z),
    .selAw(selAw),
    .selD(selD),
    .wR(wR),
    .wMD(wMD),
    .opUAL(opUAL),
    .selAddrMI(selAddrMI),
    .selB(selB)
    );
  
initial 
    begin
        repeat(20)
            begin
                opcode = $urandom_range(10);
                operatieUAL = $urandom_range(7);
                z = $urandom_range(2);
                #5;
             end
         $finish;
     end
endmodule

