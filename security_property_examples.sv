// Educational SVA examples only. Signal names are placeholders.
// Bind/adapt to the actual OpenTitan IP interface and verify assumptions first.
module security_property_examples (
  input logic clk_i,
  input logic rst_ni,
  input logic access_valid_i,
  input logic access_allowed_i,
  input logic alert_o
);
  // A denied access must not be treated as an allowed access.
  property p_denied_access_not_allowed;
    @(posedge clk_i) disable iff (!rst_ni)
      access_valid_i && !access_allowed_i |-> !access_allowed_i;
  endproperty
  a_denied_access_not_allowed: assert property (p_denied_access_not_allowed);

  // Placeholder alert expectation: replace with the actual specified latency
  // and alert policy for the IP under test before enabling this property.
  property p_denial_alert_eventually;
    @(posedge clk_i) disable iff (!rst_ni)
      access_valid_i && !access_allowed_i |-> ##[1:4] alert_o;
  endproperty
  // Intentionally not enabled by default; alert policy is IP/config dependent.
  // a_denial_alert_eventually: assert property (p_denial_alert_eventually);
endmodule
