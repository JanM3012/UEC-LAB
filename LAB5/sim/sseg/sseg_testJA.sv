module sseg_test;

    logic clk;
    logic rst_n;
    logic enabled;
    logic [3:0] digit3, digit2, digit1, digit0;
    logic [3:0] sseg_an;
    logic [6:0] sseg_ca;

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
initial begin
    clk = 1'b0;
    forever begin
        clk = #5ns ~clk;
    end
end

task reset();
    for (int i = 0; i < 2; ++i) begin
        @(negedge clk);
        rst_n = i[0];
    end
endtask

initial begin

    rst_n = 1'b0;
    enabled = 1'b0;
    digit0 = 4'hA;
    digit1 = 4'hB;
    digit2 = 4'h1;
    digit3 = 4'h2;

    $monitor ("sseg_an = 0b%b, sseg_ca = 0b%b,", sseg_an, sseg_ca);

    #20;
    rst_n = 1;
    #10;
    enabled = 1;
    #40;
    enabled = 0;
    #20;

    $finish;
end

endmodule
