`include "../rtl/zadanie.sv"

module zadanie_tb;
    bit a, b, c, d, e;
    logic y;

zadanie u_zadanie (.a, .b, .c, .d, .e, .y);

initial begin
    $monitor ("%b %b %b %b %b %b",a, b, c, d, e, y);
    a = 1; b = 1; c = 1; d = 1; e = 1;

    #10 a = 0;
    #10 a = 1; b = 1; c = 1; d = 1; e = 1;
    #10 a = 0; b = 0; c = 0; d = 0; e = 0;
end

endmodule