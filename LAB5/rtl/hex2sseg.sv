module hex2sseg (
    input logic [3:0] hex,
    output logic [6:0] sseg_ca
);

    always_comb begin
        case(hex)
            4'h0: sseg_ca = 7'b1000000;
            4'h1: sseg_ca = 7'b1111001;
            4'h2: sseg_ca = 7'b0100100;
            4'h3: sseg_ca = 7'b0110000;
            4'h4: sseg_ca = 7'b0011001;
            4'h5: sseg_ca = 7'b0010010;
            4'h6: sseg_ca = 7'b0000010;
            4'h7: sseg_ca = 7'b1111000;
            4'h8: sseg_ca = 7'b0000000;
            4'h9: sseg_ca = 7'b0010000; // tutaj zmiana z 000 na to zeby bylo 9
            4'hA: sseg_ca = 7'b0001000;
            4'hB: sseg_ca = 7'b0000011;
            4'hC: sseg_ca = 7'b1000110;
            4'hD: sseg_ca = 7'b0100001;
            4'hE: sseg_ca = 7'b0000110;
            4'hF: sseg_ca = 7'b0001110;
            
            default: sseg_ca = 7'bx;
        endcase
    end
endmodule
