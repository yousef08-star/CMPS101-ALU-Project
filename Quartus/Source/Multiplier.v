module Multiplier (
input signed [3:0] A,
input signed [3:0] B,
output wire signed [7:0] Y
);

wire signed [7:0] A_ext;
wire signed [7:0] B_ext;
 
assign A_ext = {{4{A[3]}}, A};
assign B_ext = {{4{B[3]}}, B};
wire signed [15:0] product;
assign product = A_ext * B_ext;
assign Y = product[7:0];
endmodule
