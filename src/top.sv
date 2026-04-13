`include "src/decoder.sv"
`include "src/adder.sv"

module top (
    /** Input Ports */
    input wire [3:0] val1,
    input wire [3:0] val2,
    /** Output Ports */
    output logic [7:0] seg7  
);

wire [4:0] res;

adder add_inst (
    .val1(val1),
    .val2(val2),
    .res(res)
);

decoder dec_inst (
    .val1(res[3:0]),
    .seg7(seg7[6:0])
);

assign seg7[7] = res[4];

endmodule