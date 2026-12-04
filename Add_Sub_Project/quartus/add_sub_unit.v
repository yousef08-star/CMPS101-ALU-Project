// CMPS101 Addition/Subtraction unit interface.
// This module supports S=10 (addition) and S=11 (subtraction).
// S=00 and S=01 are owned by the multiplication/division modules
// in the complete team ALU; this submodule drives zero for those modes.

module add_sub_unit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [1:0] S,
    output wire [7:0] R,
    output wire [3:0] Rem,
    output wire       SF,
    output wire       ZF,
    output wire       DZF
);

    wire sub_select;
    wire add_sub_result_enable;
    wire [7:0] arithmetic_result;

    assign sub_select = S[0];
    assign add_sub_result_enable = (S == 2'b10) || (S == 2'b11);

    add_sub arithmetic_core (
        .A(A),
        .B(B),
        .SUB(sub_select),
        .R(arithmetic_result)
    );

    // Only expose the arithmetic core's result for S=10 or S=11.
    assign R = add_sub_result_enable ? arithmetic_result : 8'b00000000;

    // Remainder is zero for addition and subtraction.
    // This submodule also leaves it zero for modes owned by other modules.
    assign Rem = 4'b0000;

    // Flags are calculated from the output of this submodule.
    assign SF  = R[7];
    assign ZF  = (R == 8'b00000000);
    assign DZF = 1'b0;

endmodule
