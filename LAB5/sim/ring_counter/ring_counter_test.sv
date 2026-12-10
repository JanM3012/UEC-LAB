/* Copyright (C) 2025  AGH University of Krakow */

module ring_counter_test;

localparam SIZE = 4;
localparam HOT_BIT = 1'b1;
/* Local variables and signals */

logic clk, rst_n;

logic [SIZE-1:0] value;
logic enabled;

logic [SIZE-1:0] value_exp;
/* Submodules placement */

ring_counter #(
    .SIZE(SIZE),
    .HOT_BIT(HOT_BIT)
) dut (
    .clk,
    .rst_n,
    .enabled,
    .value
);


/* Tasks and functions definitions */

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

task test_disabled_counter();
    enabled = 1'b0;

    reset();

    for (int i = 0; i < 15; ++i) begin
        assert (value == {{SIZE-1{~HOT_BIT}}, HOT_BIT}) else begin
            $error("value: exp: %1d, rcv: %1d", 4'b0, value);
        end
        @(negedge clk);
    end
endtask

task test_enabled_counter();
    enabled = 1'b1;

    reset();

    value_exp = {{SIZE-1{~HOT_BIT}}, HOT_BIT};

    for (int i = 0; i < 25; ++i) begin

        assert (value == value_exp) else begin
            $error("value: exp: %1d, rcv: %1d", i, value);
        end
        @(negedge clk);

        value_exp = {value_exp[SIZE-2:0], value_exp[SIZE-1]};

    end
endtask


/* Clock generation */

initial begin
    clk = 1'b0;

    forever begin
        clk = #5ns ~clk;
    end
end


/* Test */

initial begin
    rst_n = 1'b1;
    enabled = 1'b0;
    value_exp = {SIZE-1{1'b0}};

    test_disabled_counter();
    test_enabled_counter();

    $finish;
end

endmodule
