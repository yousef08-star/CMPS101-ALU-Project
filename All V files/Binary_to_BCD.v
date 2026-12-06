module Binary_to_BCD (
    input wire [6:0] binary,
    output reg [7:0] BCD
);

    reg [15:0] shift_reg;
    integer i;

    always @(*) begin

        shift_reg = 16'b0;
        shift_reg[6:0] = binary;

        // Double Dabble algorithm
        // Layout: [14:11] tens | [10:7] units | [6:0] binary
        for (i = 0; i < 7; i = i + 1) begin

            // Add 3 to the units digit if >= 5
            if (shift_reg[10:7] >= 5)
                shift_reg[10:7] = shift_reg[10:7] + 3;

            // Add 3 to the tens digit if >= 5
            if (shift_reg[14:11] >= 5)
                shift_reg[14:11] = shift_reg[14:11] + 3;

            // Shift left by one bit
            shift_reg = shift_reg << 1;

        end

        BCD = shift_reg[14:7];

    end

endmodule