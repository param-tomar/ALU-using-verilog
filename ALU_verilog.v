// 32-bit (parameterizable) RISC-V-ready ALU with status flags.
// YOU write the bodies marked TODO. The port list and the opcode map are fixed by the
// testbench, so do not change them.
//
// opcode  op[3:0]   result Y
//   0000  ADD       A + B
//   0001  SUB       A - B
//   0010  AND       A & B
//   0011  OR        A | B
//   0100  XOR       A ^ B
//   0101  SLL       A << shamt            (shamt = low log2(WIDTH) bits of B)
//   0110  SRL       A >> shamt  (logical)
//   0111  SRA       A >>> shamt (arithmetic: sign bit is copied in)
//   1000  SLT       1 if A < B as SIGNED numbers, else 0
//   1001  SLTU      1 if A < B as UNSIGNED numbers, else 0
//   1010  PASS_A    A
//   1011  PASS_B    B                      (what LUI needs)
//   1100  INC       A + 1
//   1101  DEC       A - 1
//   111x  illegal   Y = 0 and bad_op = 1
//
// flags
//   Z = 1 when Y == 0 (every op)
//   N = Y[WIDTH-1]    (every op)
//   C = ADD: carry out of the top bit.  SUB: carry out of A + (~B) + 1,
//       so C = 1 means "no borrow", i.e. A >= B unsigned.   All other ops: 0
//   V = ADD / SUB: signed overflow (result does not fit in WIDTH bits as a signed number).
//       All other ops: 0
module alu #(
    parameter WIDTH = 32
)(
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire [3:0]       op,
    output reg  [WIDTH-1:0] Y,
    output wire             Z,
    output wire             N,
    output reg              C,
    output reg              V,
    output reg              bad_op
);
    localparam SH = $clog2(WIDTH);
    wire [SH-1:0] shamt = B[SH-1:0];

    // hint: a (WIDTH+1)-bit sum gives you the carry bit for free:  {1'b0, A} + {1'b0, B}
    always @(*) begin
        // safe defaults so no latch is inferred
        Y      = {WIDTH{1'b0}};
        C      = 1'b0;
        V      = 1'b0;
        bad_op = 1'b0;

        case (op)
            // TODO: one branch per opcode in the table above (ADD and SUB also set C and V)
            default: bad_op = 1'b1;
        endcase
    end

    assign Z = (Y == {WIDTH{1'b0}});
    assign N = Y[WIDTH-1];
endmodule
