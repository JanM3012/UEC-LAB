module sseg (
    input logic enabled,
    input logic rst_n,
    input logic clk,
    input logic [3:0] digit3,
    input logic [3:0] digit2,
    input logic [3:0] digit1,
    input logic [3:0] digit0,
    output logic [3:0] sseg_an,
    output logic [6:0] sseg_ca
);

logic [3:0] digit_selected;

ring_counter #( 
    .HOT_BIT(1'b0)
) u_ring_counter (
    .enabled, .rst_n, .clk, .value(sseg_an)); // hot bit zamieniona logika 
sseg_mux u_sseg_mux (.digit0, .digit1, .digit2, .digit3, .sel(sseg_an), .input_selected(digit_selected));
hex2sseg u_hex2sseg (.hex(digit_selected), .sseg_ca); // wartosc h9 zmieniona wzgledem lab

endmodule
