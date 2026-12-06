
module Binary_to_BCD (
    input wire [6:0] binary,
    output reg [7:0] BCD
);

    reg [14:0] shift_reg;
    integer i;

    always @(*) begin

        // Initialize the shift register
        shift_reg = 15'b0;
        shift_reg[6:0] = binary;

        // Double Dabble algorithm
        for (i = 0; i < 7; i = i + 1) begin

            // Correct the units digit
            if (shift_reg[10:7] >= 5)
                shift_reg[10:7] = shift_reg[10:7] + 4'd3;

            // Correct the tens digit
            if (shift_reg[14:11] >= 5)
                shift_reg[14:11] = shift_reg[14:11] + 4'd3;

            // Shift the entire register
            shift_reg = shift_reg << 1;

        end

        // Extract the BCD digits
        BCD = shift_reg[14:7];

    end

endmodule

