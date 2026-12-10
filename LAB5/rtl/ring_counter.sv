/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter #(
    parameter int SIZE = 4,
    parameter logic HOT_BIT = 1'b1
) (
    input logic clk,
    input logic rst_n,
    input logic enabled,
    output logic [SIZE-1:0] value
);


/* Local variables and signals */

logic [SIZE-1:0] value_nxt;

/* Module internal logic */

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        value <= {{SIZE-1{~HOT_BIT}}, HOT_BIT};
    end else begin
        value <= value_nxt;
    end
end

always_comb begin
    value_nxt = value;
    if (enabled) begin
       value_nxt = {value_nxt[SIZE-2:0], value_nxt[SIZE-1]}; 
    end
end
endmodule
