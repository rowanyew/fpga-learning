`timescale 1ns / 1ps

module counter_tb();

    localparam [24:0] TB_MAX_CNT = 25'd3;

    reg         clk;
    reg         rst_n;
    wire [7:0]  out;

    counter #(
        .MAX_CNT(TB_MAX_CNT)
    ) counter_inst0(
        .clk    (clk),
        .rst_n  (rst_n),
        .out    (out)
    );

    // 50 MHz clock, 20 ns period
    initial clk = 1'b0;
    always #10 clk = ~clk;

    // Verify output against the expected value
    task check_out;
        input [7:0] expected;
        begin
            if (out !== expected) begin
                $display("FAIL at %0t: expected %h, got %h",
                         $time, expected, out);
                $finish;
            end
        end
    endtask

    // Check on every falling edge. (TB_MAX_CNT + 1 cycles per toggle)
    task check_toggle;
        input [7:0] old_value;
        begin
            repeat (TB_MAX_CNT) begin
                @(negedge clk);
                check_out(old_value);
            end
            @(negedge clk);
            check_out(~old_value);
        end
    endtask

    initial begin
        rst_n = 1'b0;
        repeat (2) @(negedge clk);
        check_out(8'h00);
        rst_n = 1'b1;

        check_toggle(8'h00);
        check_toggle(8'hFF);
        check_toggle(8'h00);

        // Assert reset between clock edges while out is high.
        @(posedge clk);
        #5 rst_n = 1'b0;
        #1 check_out(8'h00);

        @(negedge clk);
        rst_n = 1'b1;
        check_toggle(8'h00);

        $display("PASS");
        $finish;
    end

endmodule
