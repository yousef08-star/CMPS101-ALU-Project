# Design Notes – Addition and Subtraction

## Operation selection

| S[1:0] | Function | Behavior in this package |
|---|---|---|
| 00 | Multiplication | Handled by teammate's module; this submodule outputs zero |
| 01 | Division/remainder | Handled by teammate's module; this submodule outputs zero |
| 10 | Addition | R = A + B |
| 11 | Subtraction | R = A - B |

## Two's-complement subtraction

For an n-bit two's-complement number:

    -B = ~B + 1

Therefore:

    A - B = A + ~B + 1

The hardware shares the same adder for both operations. Each B bit is XORed with SUB, and SUB is connected to the adder carry-in.

## Flags

    SF  = R[7]
    ZF  = (R == 0)
    DZF = 0

For this submodule, Rem is always 0000.

## Width reasoning

The largest positive addition result is 7+7=14; the smallest is -8+(-8)=-16. A signed 5-bit value covers [-16,+15].

The subtraction range is -8-7=-15 through 7-(-8)=15. A signed 5-bit value also covers this range.

The 5-bit result is sign-extended to the required 8-bit output.
