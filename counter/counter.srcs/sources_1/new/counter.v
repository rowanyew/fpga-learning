module counter #(
    parameter [24:0] MAX_CNT = 25'd24_999_999
)(
    input   wire          clk,
    input   wire          rst_n,
    output  reg [7:0]     out
);

    reg [24:0] cycle_cnt;
    wire       hit;

    assign hit = (cycle_cnt == MAX_CNT);

    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n)
            cycle_cnt <= 25'd0;
        else if (hit)
            cycle_cnt <= 25'd0;
        else
            cycle_cnt <= cycle_cnt + 1'd1;
    end

    always @ (posedge clk or negedge rst_n) begin
        if (!rst_n)
            out <= 8'd0;
        else if (hit)
            out <= ~out;
    end

endmodule
