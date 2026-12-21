`timescale 1ns / 1ns

module decoder3to8_tb();

reg  [2:0] in;
wire [7:0] out;

decoder3to8 decoder3to8_inst0(
    .in     (in),
    .out    (out)
);

initial begin
    in=3'b000;  //expect out[0]
    #20;
    in=3'b001;  //expect out[1]
    #20;
    in=3'b010;  //expect out[2]
    #20;
    in=3'b011;  //expect out[3]
    #20;
    in=3'b100;  //expect out[4]
    #20;
    in=3'b101;  //expect out[5]
    #20;
    in=3'b110;  //expect out[6]
    #20;
    in=3'b111;  //expect out[7]
    #20;
    
    $stop;

end

endmodule
