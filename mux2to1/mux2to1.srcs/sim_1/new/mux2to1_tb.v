`timescale 1ns / 1ns

module mux2to1_tb();

reg a;
reg b;
reg sel;
wire out;

mux2to1 mux2_inst0(
    .a   (a),
    .b   (b),
    .sel (sel),
    .out (out)
);

initial begin
    sel=1'b0; a=1'b0; b=1'b0;
    #20;
    sel=1'b0; a=1'b0; b=1'b1;
    #20;
    sel=1'b0; a=1'b1; b=1'b0;
    #20;
    sel=1'b0; a=1'b1; b=1'b1;
    #20;

    sel=1'b1; a=1'b0; b=1'b0;
    #20;
    sel=1'b1; a=1'b0; b=1'b1;
    #20;
    sel=1'b1; a=1'b1; b=1'b0;
    #20;
    sel=1'b1; a=1'b1; b=1'b1;
    #20;

    $stop;
end

endmodule
