// File Name: Project6.v (TLC)
// Traffic Light Controller
module Project6
(
  input CLOCK_50,           // Clock
  input [17:0] SW,          // E = SW[3], NL = SW[2], EL = SW[1], W = SW[0], Reset = SW[17]
  output [6:0] HEX7, HEX6, // Timer
  output [6:0] HEX3,        // ETL
  output [6:0] HEX2,        // NLTL
  output [6:0] HEX1,        // ELTL
  output [6:0] HEX0         // WTL
);

// Instantiate Clock_Div module
  wire [36:0] CLOCKS;
  Clock_Div cd (CLOCK_50, CLOCKS);
  wire clk;
  assign clk = CLOCKS[26];

// Instantiate TLC module
  TLC tlc (
    .Clock  (clk),
    .Reset  (SW[17]),
    .E      (SW[3]),
    .NL     (SW[2]),
    .EL     (SW[1]),
    .W      (SW[0]),
    .TimerMSD (HEX7),
    .TimerLSD (HEX6),
    .ETL    (HEX3),
    .NLTL   (HEX2),
    .ELTL   (HEX1),
    .WTL    (HEX0)
  );

endmodule // Project6