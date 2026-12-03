`timescale 1ns / 10ps
/* verilator coverage_off */


typedef struct packed{
    logic[9:0] mantissa;
    logic[4:0] exponent;
    logic sign_bit;

}float_16;
typedef struct packed {
    logic[2:0] mantissa;
    logic[3:0] exponent;
    logic sign_bit;

}float_8;
 

module tb_float_addition_16
();

    localparam CLK_PERIOD = 20ns;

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


   
    float_16 in1, in2;
    float_16 out1;
    float_addition_16 fa1(.in1(in1), .in2(in2), .out(out1));
    initial begin
        in1.exponent  = 0;
        in1.mantissa = 0;
        in1.sign_bit = 0;
        in2.exponent  = 0;
        in2.mantissa = 0;
        in2.sign_bit = 0;
        
        // 2+2
        in1.exponent  = 1;
        in1.mantissa = 0;
        in1.sign_bit = 0;
        in2.exponent  = 1;
        in2.mantissa = 0;
        in2.sign_bit = 0;
        #10ns;

        // 1.5+1.5 = 3
         in1.exponent  =0;
        in1.mantissa = 10'd512;
        in1.sign_bit = 0;
        in2.exponent  = 0;
        in2.mantissa = 10'd510;
        in2.sign_bit = 0;
        // output should be 
        #10ns;

        // 1.1+1.4= 2.5
         in1.exponent  =0;
        in1.mantissa = 10'd410;
        in1.sign_bit = 0;
        in2.exponent  = 0;
        in2.mantissa = 10'd102;
        in2.sign_bit = 0;
        #10ns;
        // 2.4+2.6 = 5
        in1.exponent  =1;
        in1.mantissa = 10'd204;
        in1.sign_bit = 0;
        in2.exponent  = 1;
        in2.mantissa = 10'd307;
        in2.sign_bit = 0;
        #10ns;
        // 2.4-2.6 = 0.2
        in2.exponent  = 1;
        in2.mantissa = 10'd307;
        in2.sign_bit = 1;

        #10ns;

        // 5.1-2.6 = 2.5
        in1.exponent  = 2;
        in2.mantissa = 10'd282;
        in2.sign_bit = 0;
        #10ns;
        $finish;
    end
endmodule

/* verilator coverage_on */

