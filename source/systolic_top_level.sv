module systolic_top_level (

    input logic[63:0] inputs,
    input logic[63:0] bias,
    input logic clk, n_rst,
     input logic load,
     input logic[1:0]activation_mode,
    output logic[63:0] outputs
   
);

// input logic load,
// input logic[63:0] inputs,
// input logic load,
// input logic clk,
// input logic n_rst,
// input logic enable
logic[63:0] i1, i2;
systolic_array s(.inputs(inputs), .outputs(i1), .*);
generate
    genvar i;
    for( i = 0; i < 8; i++)begin : gen_bias_activation
        bias_adder ba(.x(i1[8*i+:8]), .bias(bias[8*i+:8]),.outputs(i2[8*i+:8]),.*);
        activation a(.inputs(i2[8*i+:8]),.outs(outputs[8*i+:8]), .*);
    end
endgenerate

endmodule
