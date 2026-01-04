`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2025 14:00:46
// Design Name: 
// Module Name: tb_alu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_alu(

    );
    
    reg [63:0] A;
    reg [63:0] B;
    reg [3:0] op_code;
    wire [63:0] result;
    
    alu uut(
    .A(A),
    .B(B),
    .op_code(op_code),
    .result(result)
    );
    
    initial begin
    
    A=64'd23;
    B=64'd20;
    
    op_code= 4'b0000;#10;
    op_code= 4'b0001;#10;
    op_code= 4'b0010;#10;
    op_code= 4'b0011;#10;
    op_code= 4'b0100;#10;
    op_code= 4'b0101;#10;
    op_code= 4'b0110;#10;
    op_code=4'b0111; #10;
    op_code=4'b1000;#10;
    op_code=4'b1001;#10;
    op_code=4'b1010;#10;
    

    end
endmodule
