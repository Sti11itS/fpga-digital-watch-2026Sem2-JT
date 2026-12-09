// Binary to Binary-Coded Decimal (BCD) Converter
// DS Project Assignment 1
// Time Display / Section 6.3 / Module 1.3
// Displaying hours, minutes, and seconds on seven-segement displays
// requires a binary to binary-coded decimal (BCD) converter.
// This module converts a 7-bit binary input (0-99) into two
// 4-bit BCD outputs representing the tens and ones digits.
//
// Note: Module allows conversion up to 'd127 even though the
// maximum expected input is 'd99. The BCD outputs will be 'd12 and
// 'd7 for an input of 'd127.
//
// Parameters:
//   None
//
// Ports:
//   bin       [6:0]   - Binary input 'b(0-110_0011) for 'd(0-99).
//   tens      [3:0]   - BCD output for the tens digit, 'd(0-9).
//   ones      [3:0]   - BCD output for the ones digit, 'd(0-9).
//

`timescale 1ns / 1ps

module binary_to_bcd (
    input  logic [6:0] bin,   // binary input, 'b(0-110_0011)
    output logic [3:0] tens,  // decimal tens digit (BCD), 'd(0-9)
    output logic [3:0] ones   // decimal ones digit (BCD), 'd(0-9)
);

  assign tens = 4'(bin / 7'd10);  // Calculate the tens digit
  assign ones = 4'(bin % 7'd10);  // Calculate the ones digit

endmodule
