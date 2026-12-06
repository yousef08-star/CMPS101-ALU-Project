# CMPS101 – Addition and Subtraction Unit

## Scope

This package implements the Addition and Subtraction portion of the CMPS101 Logic Design course project.

- Inputs A and B: 4-bit two's-complement signed values, range -8 to +7.
- Selector S=10: Addition, R=A+B.
- Selector S=11: Subtraction, R=A-B using two's complement.
- R: 8-bit signed output, sign-extended from a 5-bit arithmetic result.
- Rem: 0000 for Addition and Subtraction.
- SF: 1 when R is negative.
- ZF: 1 when R is zero.
- DZF: 0 for Addition and Subtraction.

Multiplication (S=00), division/remainder (S=01), display conversion, and the final integrated team ALU are outside this submodule's scope.

## Files

- `rtl/add_sub.v`: arithmetic core controlled by SUB.
- `rtl/add_sub_unit.v`: course-operation selector and output flags.
- `testbench/tb_add_sub_unit.v`: exhaustive self-checking testbench.
- `questa/run_simulation.do`: Questa compile and simulation script.
- `quartus/CMPS101_Add_Sub.qpf` and `.qsf`: starter Quartus project files.

## Arithmetic design

Subtraction is performed using:

A - B = A + (~B) + 1

The control signal is SUB:
- SUB=0: B XOR 0000 = B, carry-in=0, so result is A+B.
- SUB=1: B XOR 1111 = ~B, carry-in=1, so result is A+(~B)+1.

The operands are sign-extended to 5 bits before addition. Five bits are sufficient for the full addition range [-16,+14] and subtraction range [-15,+15]. The resulting 5-bit signed value is then sign-extended to 8 bits.

## Quartus instructions

1. Open Quartus Prime.
2. Create/open the project using `quartus/CMPS101_Add_Sub.qpf`.
3. Select the exact FPGA device used by your lab board. The QSF intentionally does not select a device or family; choose the exact FPGA device used by your lab board.
4. Confirm `add_sub_unit` is the top-level entity for standalone testing of this submodule.
5. Compile the project.
6. Open Tools > Netlist Viewers > RTL Viewer to inspect the synthesized logic.
7. Save the compilation report and RTL Viewer screenshots for your submission.

Do not submit a guessed device selection or pin assignment. Obtain the exact board/device and pinout from your lab instructions.

## Questa instructions

From the package root, open Questa and run:

    do questa/run_simulation.do

The testbench checks all 256 possible A/B combinations for addition and all 256 for subtraction, plus the two unsupported selector values. It checks R, Rem, SF, ZF, and DZF.

Expected final transcript summary:

    Tests executed: 514
    Errors        : 0
    PASS: All Addition/Subtraction tests passed.

If Questa is launched with a different working directory, first change the Transcript working directory to the package root, or use absolute paths in the DO script.

## Integration into the team's ALU

The final team top module must be named `alu` (or `Alu` if the instructor's exact naming convention requires it) and must expose the exact project ports:

- A[3:0], B[3:0], S[1:0]
- R[7:0], Rem[3:0]
- SF, ZF, DZF

Instantiate `add_sub_unit` inside the final ALU and route its result only when S is 10 or 11. The multiplication and division modules must supply the outputs for S=00 and S=01. Do not use `add_sub_unit` as a replacement for the complete ALU.

## Suggested submission evidence

- Verilog source files for the arithmetic core and wrapper.
- Self-checking testbench.
- Questa waveform screenshot showing A, B, S, R and flags.
- Questa Transcript screenshot showing all tests passed.
- Quartus successful compilation report.
- RTL Viewer screenshots for the arithmetic core and wrapper.
- A short design explanation describing XOR-controlled B inversion and carry-in.
- Actual board/device and pin assignments, if required by the lab.

Screenshots and generated Quartus/Questa reports must be captured from your own installed software after running the project. They are not fabricated or included as completed evidence in this starter package.
