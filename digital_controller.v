// SWYNEX Task 1 - Digital Controller (combinational specification)
// Active-high reset inhibits the output.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
