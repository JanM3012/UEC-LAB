module sseg_mux (
    input logic [3:0] digit0,
    input logic [3:0] digit1,
    input logic [3:0] digit2,
    input logic [3:0] digit3,
    input logic [3:0] sel,
    output logic [3:0] input_selected
);

    always_comb begin
        case (sel)
          4'b1110: input_selected = digit0;
          4'b1101: input_selected = digit1;
          4'b1011: input_selected = digit2;
          4'b0111: input_selected = digit3;
          default: input_selected = 4'bx; 
        endcase
    end

endmodule
