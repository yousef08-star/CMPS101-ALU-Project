// CMPS101 Logic Design - ALU (top module)
// Ports are exactly those required by the project specification.
//
// S = 00 : R = A * B             Rem = 0000
// S = 01 : R = A / B             Rem = A % B   (B = 0 -> R = 0, Rem = 0, DZF = 1)
// S = 10 : R = A + B             Rem = 0000
// S = 11 : R = A - B             Rem = 0000

module ALU (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [1:0] S,
    output reg  [7:0] R,
    output reg  [3:0] Rem,
    output wire       SF,
    output wire       ZF,
    output wire       DZF
);

    wire [7:0] R_mul;
    wire [7:0] R_div;
    wire [3:0] Rem_div;
    wire       dzf_div;
    wire [7:0] R_addsub;

    // Multiplication
    Multiplier u_mul (
        .A(A),
        .B(B),
        .Y(R_mul)
    );

    // Division and remainder
    Division u_div (
        .A(A),
        .B(B),
        .R(R_div),
        .Rem(Rem_div),
        .DZF(dzf_div)
    );

    // Addition / subtraction: S[0] = 0 -> add (S = 10), S[0] = 1 -> subtract (S = 11)
    add_sub u_addsub (
        .A(A),
        .B(B),
        .SUB(S[0]),
        .R(R_addsub)
    );

    // Result and remainder selection
    always @(*) begin
        case (S)
            2'b00:   begin R = R_mul;    Rem = 4'b0000;  end
            2'b01:   begin R = R_div;    Rem = Rem_div;  end
            2'b10:   begin R = R_addsub; Rem = 4'b0000;  end
            2'b11:   begin R = R_addsub; Rem = 4'b0000;  end
            default: begin R = 8'b0;     Rem = 4'b0000;  end
        endcase
    end

    // Flags
    assign SF  = R[7];                    // result is negative
    assign ZF  = (R == 8'b00000000);      // result is zero
    assign DZF = dzf_div & (S == 2'b01);  // divide by zero, only in division mode

endmodule
