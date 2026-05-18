// File Name: B4to7SEG.v
// Converts 4-bit unsigned binary number to two decimal HEX digits
module B4to7SEG(
  input Blank,        // Display is off when Blank is 1
  input [3:0] N,      // 4-bit unsigned number
  output [6:0] MSD,   // Most significant digit
  output [6:0] LSD    // Least significant digit
);

// Declare look-up table
  reg [6:0] lut [0:9];

// Load the look-up table
  initial begin
    lut[0] = 7'b1000000; // 0
    lut[1] = 7'b1111001; // 1
    lut[2] = 7'b0100100; // 2
    lut[3] = 7'b0110000; // 3
    lut[4] = 7'b0011001; // 4
    lut[5] = 7'b0010010; // 5
    lut[6] = 7'b0000010; // 6
    lut[7] = 7'b1111000; // 7
    lut[8] = 7'b0000000; // 8
    lut[9] = 7'b0011000; // 9
  end

// Assign MSD and LSD
  assign MSD = (Blank || (N < 10)) ? 7'b1111111 : lut[N / 10];
  assign LSD = Blank ? 7'b1111111 : lut[N % 10];

endmodule  // B4to7SEG