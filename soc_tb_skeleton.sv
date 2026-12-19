// Minimal clock/reset skeleton only; not a drop-in OpenTitan chip testbench.
// Use the upstream chip-level DV environment and interfaces for real verification.
module soc_tb_skeleton;
  timeunit 1ns;
  timeprecision 1ps;
  bit clk = 0;
  bit rst_n = 0;
  always #5ns clk = ~clk;

  initial begin
    repeat (8) @(posedge clk);
    rst_n <= 1'b1;
    $display("Clock/reset skeleton active. No OpenTitan DUT instantiated.");
    repeat (20) @(posedge clk);
    $finish;
  end
endmodule
