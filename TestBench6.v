`timescale 1ns/1ps
module TestBench6();
  reg CLK;
  reg [17:0] SW;  // E = SW[3], NL = SW[2], EL = SW[1], W = SW[0], Reset = SW[17]
  wire [6:0] HEX7, HEX6; // Timer
  wire [6:0] HEX3;        // ETL
  wire [6:0] HEX2;        // NLTL
  wire [6:0] HEX1;        // ELTL
  wire [6:0] HEX0;        // WTL

// Instantiate the TLC module
  TLC tlc (
    .Clock         (CLK),
    .Reset         (SW[17]),
    .E             (SW[3]),
    .NL            (SW[2]),
    .EL            (SW[1]),
    .W             (SW[0]),
    .TimerMSD      (HEX7),
    .TimerLSD      (HEX6),
    .ETL           (HEX3),
    .NLTL          (HEX2),
    .ELTL          (HEX1),
    .WTL           (HEX0)
  );

// Define Clock
  initial CLK = 0;

  always #0.5 CLK = ~CLK;

  initial begin
    SW = 18'b0;
    SW[17] = 1;
    #5;
    SW[17] = 0;

    // no sensors, cycling
    SW = 18'b0;
    #50;

    // only E
    SW[3] = 1;
    #30;

    // E and NL
    SW[2] = 1;
    #30;

    // all sensors
    SW = 18'b0;
    SW[3] = 1; SW[2] = 1; SW[1] = 1; SW[0] = 1;
    #50;

    // reset
    SW[17] = 1;
    #1;
    SW[17] = 0;
    #20;

    // only EL
    SW = 18'b0;
    SW[1] = 1;
    #30;

    // only NL
    SW = 18'b0;
    SW[2] = 1;
    #30;

    // only W
    SW = 18'b0;
    SW[0] = 1;
    #30;

    // EL then add E
    SW = 18'b0;
    SW[1] = 1;
    #15;
    SW[3] = 1;
    #30;

    // E and EL then add NL
    SW = 18'b0;
    SW[3] = 1; SW[1] = 1;
    #15;
    SW[2] = 1;
    #50;

    // all sensors then remove one by one
    SW = 18'b0;
    SW[3] = 1; SW[2] = 1; SW[1] = 1; SW[0] = 1;
    #20;
    SW[1] = 0;  // remove EL
    #20;
    SW[2] = 0;  // remove NL
    #20;
    SW[3] = 0;  // remove E
    #20;

    // rapid sensor changes during yellow
    SW = 18'b0;
    SW[3] = 1; SW[2] = 1;
    #12;
    SW[2] = 0;
    #2;
    SW[1] = 1;
    #20;
  end

endmodule // TestBench6