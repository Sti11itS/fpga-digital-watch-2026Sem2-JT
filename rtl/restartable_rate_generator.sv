// Restartable Rate Generator
// DS Project Assignment 1
// Time Display / Section 6.6 / Module 1.6
// Generates a Mod-N counter that produces a tick at a specified rate when
// enabled. The rate is defined by the CYCLE_COUNT parameter. The generated
// Mod_CYCLE_COUNT counter can be restarted by deasserting and reasserting
// the run signal.
//
// Parameters:
//   CYCLE_COUNT: - Number of clock cycles per tick (default: 2).
//
// Ports:
//   clk:         - Clock input.
//   run:         - When high, the generated Mod_CYCLE_COUNT instant is
//                  enabled and produces ticks after successfully reaching
//                  each full cycle.
//   tick:        - Output tick signal, high when both run is high and the
//                  tick_qualifier is high.
//
// Local Variables:
//   CountWidth:    - Bit width of parameter CYCLE_COUNT.
//   rst_count:     - Reset signal for the generated `mod_n_counter` counter.
//   enable_count:  - Enable signal for the generated `mod_n_counter` counter.
//   count:         - Count output of the generated `mod_n_counter` counter.
//   tick_qualifier:- High when the generated `mod_n_counter` counter reaches
//                    its maximum value.
//   running:       - Indicates whether the rate generator is enabled based
//                    on input signal `run`.
//
// Introduction to the `generate` statement
// A learning opportunity to showcase the `generate` statement
//
// Also, this module is built as a Moore FSM, where the output `tick` is based
// only on state and not on any input signals. See `running`
//

`timescale 1ns / 1ps

module restartable_rate_generator #(
    parameter int CYCLE_COUNT = 2
) (
    input  logic clk,
    input  logic run,
    output logic tick
);

  // Declare Local Parameters and Signals
  // Get required bit width for the counter based on CYCLE_COUNT
  localparam int CountWidth = $clog2(CYCLE_COUNT);

  // Becomes high at the end of each cycle
  logic tick_qualifier;

  // Generate a Mod-N counter based on the CYCLE_COUNT parameter
  generate
    if (CYCLE_COUNT > 1) begin : g_general
      logic rst_count;
      logic enable_count;
      logic [CountWidth-1:0] count;
      mod_n_counter #(
          .N(CYCLE_COUNT),
          .WIDTH(CountWidth)
      ) u_count (
          .clk(clk),
          .rst(rst_count),
          .enable(enable_count),
          .count(count)
      );

      assign rst_count = !run;
      assign enable_count = run;
      assign tick_qualifier = (count == CountWidth'(CYCLE_COUNT - 1));
    end else begin : g_special
      assign tick_qualifier = 1'b1;
    end
  endgenerate

  // Running State Logic
  logic running = 1'b0;  // Immediate Initialisation, affects `tick` output
  always_ff @(posedge clk) running <= run;

  // Output Logic
  assign tick = running && tick_qualifier;

endmodule
