// CMPS101 Logic Design - 4-bit signed adder/subtractor
// SUB=0: A+B
// SUB=1: A-B, implemented as A + (~B) + 1
//
// A and B are 4-bit two's-complement numbers (-8 to +7).
// The 5-bit internal result is sufficient for both operations:
// addition range [-16, +14], subtraction range [-15, +15].

module add_sub (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       SUB,
    output wire [7:0] R
);

    wire [3:0] B_xor;
    wire [4:0] A_ext;
    wire [4:0] B_ext;
    wire [4:0] result5;

    // Four XOR gates conditionally complement B for subtraction.
    assign B_xor = B ^ {4{SUB}};

    // Sign-extend each operand from 4 bits to 5 bits.
    assign A_ext = {A[3], A};
    assign B_ext = {B_xor[3], B_xor};

    // SUB is also the carry-in:
    // SUB=0 -> A+B+0
    // SUB=1 -> A+(~B)+1 = A-B
    assign result5 = A_ext + B_ext + SUB;

    // Sign-extend the 5-bit signed result to the required 8-bit output.
    assign R = {{3{result5[4]}}, result5};

endmodule
