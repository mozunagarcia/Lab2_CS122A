`include "src/top.sv"
`timescale 1ns/1ps         // Set tick to 1ns. Set sim resolution to 1ps.

/**
 * Note:
 *  The TB below is only an example of a testbench written in SV.
 *  Adapt this for your lab assignments as you see fit.
 *  An example clk signal has been added to show what a signal decl and usage looks like.
 *     You are welcome to delete the clk signal if it's not needed.
 *     For instance, purely combinational circuits do not need clks.
 *     So for labs without sequential elements, you can remove them.
 */

module top_tb;

/** declare tb signals below */
logic [3:0] val1_tb;
logic [3:0] val2_tb;
logic [7:0] seg7_tb;

/** declare module(s) below */
top dut                    // declare an inst of top called "dut" (device under test)
(
    /** hook up tb signals to dut signals */
    .val1(val1_tb),          // connect dut's bcd input to bcd_tb
    .val2(val2_tb),
    .seg7(seg7_tb)         // connect dut's seg7 output to seg7_tb
);

initial begin
    $dumpfile("build/top.vcd"); // intermediate file for waveform generation
    $dumpvars(0, top_tb);       // capture all signals under top_tb
end

initial begin
    /** testbench logic goes below */

    // No overflow 
    val1_tb = 4'd0;  val2_tb = 4'd0;  #10;  // 0+0 = 0,  dp=0
    val1_tb = 4'd3;  val2_tb = 4'd4;  #10;  // 3+4 = 7,  dp=0
    val1_tb = 4'd7;  val2_tb = 4'd7;  #10;  // 7+7 = 14, dp=0
    val1_tb = 4'd9;  val2_tb = 4'd6;  #10;  // 9+6 = 15, dp=0

    // Overflow cases 
    val1_tb = 4'd8;  val2_tb = 4'd8;  #10;  // 8+8  = 16 -> shows 0, dp=1
    val1_tb = 4'd9;  val2_tb = 4'd9;  #10;  // 9+9  = 18 -> shows 2, dp=1
    val1_tb = 4'd15; val2_tb = 4'd15; #10;  // 15+15= 30 -> shows 14, dp=1
    val1_tb = 4'd15; val2_tb = 4'd1;  #10;  // 15+1 = 16 -> shows 0, dp=1

    $finish;
end

endmodule
