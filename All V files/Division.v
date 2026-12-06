module Division (
    input  signed [3:0] A,
    input  signed [3:0] B,

    output wire signed [7:0] R,
	 
    output wire signed [3:0] Rem,
	 
    output wire DZF
);

    wire signed [7:0] A_ext;
	 
	 
    wire signed [7:0] B_ext;

	 
    assign A_ext = {{4{A[3]}}, A};
	 
    assign B_ext = {{4{B[3]}}, B};

    assign DZF = (B == 4'b0000);

	 
	 
    assign R = (B == 4'b0000) ? 8'sd0 : A_ext / B_ext;

    assign Rem = (B == 4'b0000) ? 4'sd0 : A_ext % B_ext;
	 

endmodule
