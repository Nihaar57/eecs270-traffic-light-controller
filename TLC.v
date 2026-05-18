// File Name: TLC.v
// Implementation of the traffic light controller  
module TLC(
  input Clock,
  input Reset,
  input E, NL, EL, W,
  output [6:0] TimerMSD, TimerLSD,
  output reg [6:0] ETL, NLTL, ELTL, WTL
  );

// State encodings
  localparam A   = 3'b000;
  localparam A_Y = 3'b001;
  localparam B   = 3'b010;
  localparam B_Y = 3'b011;
  localparam C   = 3'b100;
  localparam C_Y = 3'b101;

// Timer values
  localparam GREEN_TIME  = 4'd10;
  localparam YELLOW_TIME = 4'd1;

// Traffic light color assignments
  localparam GREEN  = 7'b0010000;
  localparam YELLOW = 7'b0010001;
  localparam RED    = 7'b0101111;

// State and timer registers
  reg [2:0] state, next_state;
  reg [3:0] timer;

  wire TimerExpired;
  wire TimerBlank;

  assign TimerExpired = (timer == 4'd1);
  assign TimerBlank   = (state == A_Y || state == B_Y || state == C_Y);

// Initial state
  initial begin
    state = C;
    timer = GREEN_TIME;
  end

// State Transitions (FSM/Transition List Style)
  always @* begin
    next_state = state;   

    if (Reset)
      next_state = A;
    else begin
      case (state)
        A: begin
          if (!TimerExpired)
            next_state = A;
          else if ((E || W) && !NL && !EL)
            next_state = A;      // stay
          else
            next_state = A_Y;
        end

        B: begin
          if (!TimerExpired)
            next_state = B;
          else if ((NL || E) && !EL && !W)
            next_state = B;
          else
            next_state = B_Y;
        end

        C: begin
          if (!TimerExpired)
            next_state = C;
          else if (EL && !E && !W && !NL)
            next_state = C;
          else
            next_state = C_Y;
        end

        A_Y: begin
          if (TimerExpired) begin
            if      (!E && !W && !NL && !EL)  next_state = C;  // no input
            else if (!E && !W && !NL &&  EL)  next_state = C;  // only EL
            else if (!E && !W &&  NL && !EL)  next_state = B;  // only NL
            else if (!E && !W &&  NL &&  EL)  next_state = B;  // NL+EL
            else if ( E && !W && !NL && !EL)  next_state = A;  // only E
            else if ( E && !W && !NL &&  EL)  next_state = C;  // E+EL
            else if ( E && !W &&  NL && !EL)  next_state = B;  // E+NL
            else if ( E && !W &&  NL &&  EL)  next_state = B;  // E+NL+EL
            else if (!E &&  W && !NL && !EL)  next_state = A;  // only W
            else if (!E &&  W && !NL &&  EL)  next_state = C;  // W+EL
            else if (!E &&  W &&  NL && !EL)  next_state = B;  // W+NL
            else if (!E &&  W &&  NL &&  EL)  next_state = B;  // W+NL+EL
            else if ( E &&  W && !NL && !EL)  next_state = A;  // E+W
            else if ( E &&  W && !NL &&  EL)  next_state = C;  // E+W+EL
            else if ( E &&  W &&  NL && !EL)  next_state = B;  // E+W+NL
            else if ( E &&  W &&  NL &&  EL)  next_state = B;  // E+W+NL+EL
          end
        end

        B_Y: begin
          if (TimerExpired) begin
            if      (!E && !W && !NL && !EL)  next_state = A;  // no input
            else if (!E && !W && !NL &&  EL)  next_state = C;  // only EL
            else if (!E && !W &&  NL && !EL)  next_state = B;  // only NL
            else if (!E && !W &&  NL &&  EL)  next_state = C;  // NL+EL
            else if ( E && !W && !NL && !EL)  next_state = A;  // only E
            else if ( E && !W && !NL &&  EL)  next_state = C;  // E+EL
            else if ( E && !W &&  NL && !EL)  next_state = B;  // E+NL
            else if ( E && !W &&  NL &&  EL)  next_state = C;  // E+NL+EL
            else if (!E &&  W && !NL && !EL)  next_state = A;  // only W
            else if (!E &&  W && !NL &&  EL)  next_state = C;  // W+EL
            else if (!E &&  W &&  NL && !EL)  next_state = A;  // W+NL
            else if (!E &&  W &&  NL &&  EL)  next_state = C;  // W+NL+EL
            else if ( E &&  W && !NL && !EL)  next_state = A;  // E+W
            else if ( E &&  W && !NL &&  EL)  next_state = C;  // E+W+EL
            else if ( E &&  W &&  NL && !EL)  next_state = A;  // E+W+NL
            else if ( E &&  W &&  NL &&  EL)  next_state = C;  // E+W+NL+EL
          end
        end

        C_Y: begin
          if (TimerExpired) begin
            if      (!E && !W && !NL && !EL)  next_state = B;  // no input
            else if (!E && !W && !NL &&  EL)  next_state = C;  // only EL
            else if (!E && !W &&  NL && !EL)  next_state = B;  // only NL
            else if (!E && !W &&  NL &&  EL)  next_state = B;  // NL+EL
            else if ( E && !W && !NL && !EL)  next_state = A;  // only E
            else if ( E && !W && !NL &&  EL)  next_state = A;  // E+EL
            else if ( E && !W &&  NL && !EL)  next_state = B;  // E+NL
            else if ( E && !W &&  NL &&  EL)  next_state = B;  // E+NL+EL
            else if (!E &&  W && !NL && !EL)  next_state = A;  // only W
            else if (!E &&  W && !NL &&  EL)  next_state = A;  // W+EL
            else if (!E &&  W &&  NL && !EL)  next_state = A;  // W+NL
            else if (!E &&  W &&  NL &&  EL)  next_state = A;  // W+NL+EL
            else if ( E &&  W && !NL && !EL)  next_state = A;  // E+W
            else if ( E &&  W && !NL &&  EL)  next_state = A;  // E+W+EL
            else if ( E &&  W &&  NL && !EL)  next_state = A;  // E+W+NL
            else if ( E &&  W &&  NL &&  EL)  next_state = A;  // E+W+NL+EL
          end
        end
      endcase
    end
  end

// State Update
  always @(posedge Clock) begin
    if (Reset) begin
        state <= A;
        timer <= GREEN_TIME;
    end
    else begin
        if (TimerExpired) begin
            state <= next_state;         // only change state when timer expires
            timer <= (next_state == A_Y || next_state == B_Y || next_state == C_Y)
                     ? YELLOW_TIME : GREEN_TIME;
        end
        else begin
            timer <= timer - 1;
        end
    end
  end

// Instantiate B4to7SEG module to set TimerMSD and TimerLSD
  B4to7SEG TimerDisplay(
    .Blank(TimerBlank),
    .N(timer),
    .MSD(TimerMSD),
    .LSD(TimerLSD)
  );

// Specify light colors in each control state
  always @* begin
    case (state)
      // Green states
      A: begin
        ETL  = GREEN;
        WTL  = GREEN;
        NLTL = RED;
        ELTL = RED;
      end

      B: begin
        NLTL = GREEN;
        ETL  = GREEN;  // ETL stays green if it's allowed to flow in B
        WTL  = RED;
        ELTL = RED;
      end

      C: begin
        ELTL = GREEN;
        ETL  = RED;
        WTL  = RED;
        NLTL = RED;
      end

      // Yellow states: only flows that are stopping get yellow
      A_Y: begin
        ETL  = (next_state == C) ? YELLOW : GREEN;
        WTL  = YELLOW;
        NLTL = RED;
        ELTL = RED;
      end

      B_Y: begin
        NLTL = YELLOW;
        ETL  = (next_state == C) ? YELLOW : GREEN;
        WTL  = RED;
        ELTL = RED;
      end

      C_Y: begin
        ELTL = YELLOW;
        ETL  = RED;
        WTL  = RED;
        NLTL = RED;
      end

      default: begin
        ETL  = RED;
        WTL  = RED;
        NLTL = RED;
        ELTL = RED;
      end
    endcase
  end

endmodule  // TLC