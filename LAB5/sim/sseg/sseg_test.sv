module sseg_test;

    logic clk;
    logic rst_n;
    logic enabled;
    logic [3:0] digit3, digit2, digit1, digit0;
    logic [3:0] sseg_an;
    logic [6:0] sseg_ca;

    // Oczekiwane kody 7-segmentowe dla 0-F
    localparam logic [6:0] EXPECTED_CA [0:15] = '{
        7'b1000000, // 0
        7'b1111001, // 1
        7'b0100100, // 2
        7'b0110000, // 3
        7'b0011001, // 4
        7'b0010010, // 5
        7'b0000010, // 6
        7'b1111000, // 7
        7'b0000000, // 8
        7'b0010000, // 9
        7'b0001000, // A
        7'b0000011, // B
        7'b1000110, // C
        7'b0100001, // D
        7'b0000110, // E
        7'b0001110  // F
    };

    sseg dut (
        .enabled(enabled),
        .rst_n(rst_n),
        .clk(clk),
        .digit3(digit3),
        .digit2(digit2),
        .digit1(digit1),
        .digit0(digit0),
        .sseg_an(sseg_an),
        .sseg_ca(sseg_ca)
    );

    // Generator zegara
    initial begin
        clk = 1'b0;
        forever #5ns clk = ~clk;
    end

    // 1. Task resetu (identyczny jak w szablonie FSM)
    task reset();
        for (int i = 0; i < 2; ++i) begin
            @(negedge clk);
            rst_n = i[0];
        end
    endtask

    // 2. Sprawdzenie czy układ stoi w miejscu, gdy enabled == 0
    task test_disabled();
        enabled = 1'b0;
        digit0  = 4'hA;
        digit1  = 4'hB;
        digit2  = 4'h1;
        digit3  = 4'h2;

        for (int i = 0; i < 5; ++i) begin
            @(negedge clk);
            assert (sseg_an == 4'b1110) else
                $error("Disabled sseg_an: exp: %b, rcv: %b", 4'b1110, sseg_an);
            assert (sseg_ca == EXPECTED_CA[4'hA]) else
                $error("Disabled sseg_ca: exp: %b, rcv: %b", EXPECTED_CA[4'hA], sseg_ca);
        end
    endtask

    // 3. Sprawdzenie multipleksowania wszystkich 4 cyfr przy enabled == 1
    task test_multiplexing();
        logic [3:0] exp_an;
        logic [3:0] digits [0:3];

        digits = '{4'hA, 4'hB, 4'h1, 4'h2};
        digit0 = digits[0];
        digit1 = digits[1];
        digit2 = digits[2];
        digit3 = digits[3];

        @(negedge clk);
        enabled = 1'b1;

        // Sprawdzamy 8 taktów (dwa pełne obiegi po wszystkich 4 wyświetlaczach)
        for (int i = 0; i < 8; ++i) begin
            @(negedge clk);
            // Po pierwszym posedge licznik przesuwa się z 1110 na 1101 (indeks (i+1)%4)
            exp_an = ~(4'b0001 << ((i + 1) % 4));

            assert (sseg_an == exp_an) else
                $error("Mux step %0d sseg_an: exp: %b, rcv: %b", i, exp_an, sseg_an);

            assert (sseg_ca == EXPECTED_CA[digits[(i + 1) % 4]]) else
                $error("Mux step %0d sseg_ca: exp: %b, rcv: %b", i, EXPECTED_CA[digits[(i + 1) % 4]], sseg_ca);
        end

        enabled = 1'b0;
    endtask

    // 4. Przetestowanie wszystkich znaków 0-F w dekoderze
    task test_all_hex();
        reset();
        enabled = 1'b0;

        for (int val = 0; val < 16; ++val) begin
            @(negedge clk);
            digit0 = val[3:0];
            #1ns; // czas na propagację logiki kombinacyjnej
            assert (sseg_ca == EXPECTED_CA[val]) else
                $error("Hex %h sseg_ca: exp: %b, rcv: %b", val[3:0], EXPECTED_CA[val], sseg_ca);
        end
    endtask

    // Główny blok uruchamiający testy
    initial begin
        enabled = 1'b0;
        digit0 = '0; digit1 = '0; digit2 = '0; digit3 = '0;

        reset();
        test_disabled();
        test_multiplexing();
        test_all_hex();

        $display("ALL TESTS PASSED!");
        $finish;
    end

endmodule