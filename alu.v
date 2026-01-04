`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2025 13:50:28
// Design Name: 
// Module Name: alu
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


module alu #(
  parameter N=64)
  (
input [N-1:0] A,
input [N-1:0] B,
input [3:0] op_code,
output reg [N-1:0]result 
    );
    
    always@(*) begin
    result ={N{1'b0}};
    case(op_code)
    
    4'b0000 : result = A+B; //addition
    4'b0001 : result = A-B; //subtraction
    4'b0010 : result = A&B; //AND operation
    4'b0011 : result = A|B; // OR operation
    4'b0100 : result = A^B; // xor operation
    4'b0101 : result = A>>1; //right shift
    4'b0110 : result = A<<1; //left shift
    4'b0111 : result = ~A; // NOT
    4'b1000 : result = A;  // buffer
    4'b1001 : result = A==B; // compare equal
    4'b1010 : result = A<B; //compare less than
    4'b1011 : result = A>B; //compare greater than
    
        default : result = {N{1'b0}};
        
    endcase
    end
endmodule
