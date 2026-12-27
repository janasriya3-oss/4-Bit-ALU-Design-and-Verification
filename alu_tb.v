
`timescale 1ns/1ps

module alu_tb (
    input  wire       CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N,
    output wire [6:0] HEX1_N,
    output wire [6:0] HEX2_N,
    output wire [6:0] HEX3_N,
    output wire [6:0] HEX4_N,
    output wire [6:0] HEX5_N
);

// ALU MODULE CONNECTION
alu_4bit uut (
    .CLOCK_50(CLOCK_50),
    .SW(SW),
    .KEY_N(KEY_N),
    .LEDR(LEDR),
    .HEX0_N(HEX0_N),
    .HEX1_N(HEX1_N),
    .HEX2_N(HEX2_N),
    .HEX3_N(HEX3_N),
    .HEX4_N(HEX4_N),
    .HEX5_N(HEX5_N)
);

endmodule
