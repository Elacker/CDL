`timescale 1ns / 10ps
/* verilator coverage_off */

module tb_perceptron ();
    // 100 mhz
    localparam CLK_PERIOD = 10ns;

    logic clk, n_rst;

    // clockgen
    always begin
        clk = 0;
        #(CLK_PERIOD / 2.0);
        clk = 1;
        #(CLK_PERIOD / 2.0);
    end

    task reset_dut;
    begin
        n_rst = 0;
        @(posedge clk);
        @(posedge clk);
        @(negedge clk);
        n_rst = 1;
        @(negedge clk);
        @(negedge clk);
    end
    endtask

    // input logic[7:0]  x,

    // input logic[7:0] previous_sum,
    // input logic[7:0] weight,
    // input logic load,
    // output logic[7:0] x_out,
    // output logic[7:0] out,
    // input logic clk,
    // input logic n_rst

    logic[7:0] previous_sum,
     float8 weight,
     logic load,
     logic[7:0] x_out,
     logic[7:0] out,



    // bus model tasks
    perceptron pe(.*);
    
    initial begin
        previous_sum = 0;
        weight =0;
        load =1;
        
        // load a weight
        @(poseedge clk);
        weight.sign_bit =1;
        weight.mantissa =;
        weight.exponent =1;

        @(poseedge clk);

        @(poseedge clk);

        @(poseedge clk);

        @(poseedge clk);

        @(poseedge clk);
 
        $finish;
    end
endmodule

/* verilator coverage_on */

