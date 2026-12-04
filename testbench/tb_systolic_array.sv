`timescale 1ns / 10ps
/* verilator coverage_off */

// /* verilator lint_off DECLFILENAME */
// /* verilator lint_off MODDUP */
// package float_pkg;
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
// endpackage 

module tb_systolic_array ();

    localparam CLK_PERIOD = 20ns;
    localparam BIAS = 7;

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


    // bus model tasks
    // task reset_model;
    // begin
    //     model_reset = 1'b1;
    //     #(0.1);
    //     model_reset = 1'b0;
    // end
    // endtask
    
    // task load_weights;
    //     input logic [7:0] weights[8][8];
        
    // begin
    //     load =1;
    //     for(int i =0; i < 8;i++)begin
    //         for(int j = 0; j<8;j++)begin
    //           inputs[j*8+:8] = weights[j][7-i];
    //         end
    //         @(posedge clk);
    //     end
    // end
    // endtask
    

    // task run_inputs;
    //     input logic [63:0] inp;
    //     input logic wait_end
    // begin
    //     if(wait_end)begin
    //         for(int i  =7; i >=0;i++)begin
    //             inputs =0;
    //             inputs[8*i-1+:8]=inp[8*i-1+:8];
    //             @(posedge clk);
    //         end
            
    //     end else begin 
    //         inputs =0;
    //         inputs[8*i-1+:8]=inp[8*i-1+:8];
    //     end
    // end
    // endtask

logic [63:0] inputs;
logic [63:0] outputs;
    logic load;

 task  load_weights(
input logic [7:0] w [8][8]
);
        for (int i = 0; i < 8; i++) begin
            @(negedge clk);
            load = 1;
            for (int j = 0; j < 8; j++)
                inputs[j*8 +: 8] = w[j][7-i];
        end
        @(negedge clk);
        load = 0;
        inputs = 0;
    endtask

    // x[v][r] = element r of input vector v; row r is delayed by r cycles
    task  run_inputs(
    input logic [7:0] x [8][8], 
    input int nvec
    );
        for (int t = 0; t < nvec + 7; t++) begin
            @(negedge clk);
            load = 0;
            inputs = 0;
            for (int r = 0; r < 8; r++)
                if ((t - r >= 0) && (t - r < nvec))
                    inputs[r*8 +: 8] = x[t-r][r];
        end
        @(negedge clk);
        inputs = 8'd0;
    endtask

    logic [7:0] w [8][8];
    logic [7:0] x [8][8];
    float_8 n1;
    float_8 n2;
    float_8 n3;
    float_8 n4;

systolic_array s(.*);

initial begin
        n1=0;
        n2=0;
        n4=0;

        n1.exponent = BIAS;
        n2.exponent = 1+BIAS;
        n3.exponent = 1+BIAS;
        n3.mantissa =3'd4;
        n4.exponent = 2+BIAS;


        n_rst = 0; 
        load = 0; 
        inputs = 0;
        reset_dut();
        n_rst = 1;

        // logic [7:0] mem_init [8][8] = '{
        w ='{
            '{n1, 0, 0,  0, 0,  0, 0,  0},
            '{0,  n1, 0,  0, 0,  0, 0,  0},
            '{0, 0, n1,  0, 0,  0, 0,  0},
            '{0, 0, 0,  n1, 0,  0, 0,  0},
            '{0, 0, 0,  0, n1,  0, 0,  0},
            '{0, 0, 0,  0, 0,  n1, 0,  0},
            '{0, 0, 0,  0, 0,  0, n1,  0},
            '{0, 0, 0,  0, 0,  0, 0, n1}
        };
        x ='{
            '{n1, 0, 0,  0, 0,  0, 0,  0},
            '{0, n1, 0,  0, 0,  0, 0,  0},
            '{0, 0, n1,  0, 0,  0, 0,  0},
            '{0, 0, 0,  n1, 0,  0, 0,  0},
            '{0, 0, 0,  0, n1,  0, 0,  0},
            '{0, 0, 0,  0, 0,  n1, 0,  0},
            '{0, 0, 0,  0, 0,  0, n1,  0},
            '{0, 0, 0,  0, 0,  0, 0,  n1}
        };
        load_weights(w);
        run_inputs(x, 1);
        repeat (30) @(negedge clk);   // outputs also appear skewed; check the waveform
        

         // logic [7:0] mem_init [8][8] = '{
        w ='{
            '{n4, 0, 0,  0, 0,  0, 0,  0},
            '{0, n1, 0,  0, 0,  0, 0,  0},
            '{0, 0, n1,  0, 0,  0, 0,  0},
            '{0, 0, 0, n1, 0,  0, 0,  0},
            '{0, 0, 0,  0, n1,  0, 0,  0},
            '{0, 0, 0,  0, 0,  n1, 0,  0},
            '{0, 0, 0,  0, 0,  0, n1,  0},
            '{0, 0, 0,  0, 0,  0, 0,  n1}
        };
        x ='{
            '{n1, 0, 0,  0, 0,  0, 0,  0},
            '{0, n1, 0,  0, 0,  0, 0,  0},
            '{0, 0, n1,  0, 0,  0, 0,  0},
            '{0, 0, 0, n1, 0,  0, 0,  0},
            '{0, 0, 0,  0, n1,  0, 0,  0},
            '{0, 0, 0,  0, 0,  n2, 0,  0},
            '{0, 0, 0,  0, 0,  0, n1,  0},
            '{0, 0, 0,  0, 0,  0, 0,  n1}
        };
        load_weights(w);
        run_inputs(x, 1);
        repeat (60) @(negedge clk);   // outputs also appear skewed; check the waveform
        
          // logic [7:0] mem_init [8][8] = '{
        w ='{
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  n3, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0},
            '{0, 0, 0,  0, 0,  0, 0,  0}
        };
        x ='{
            '{n1, 0, 0,  0, 0,  0, 0,  0},
            '{0, n1, 0,  0, 0,  0, 0,  0},
            '{0, 0, n1,  0, 0,  0, 0,  0},
            '{0, 0, 0,  n1, 0,  0, 0,  0},
            '{0, 0, 0,  0, n1,  0, 0,  0},
            '{0, 0, 0,  0, 0,  n2, 0,  0},
            '{0, 0, 0,  0, 0,  0, n1,  0},
            '{0, 0, 0,  0, 0,  0, 0,  n1}
        };
        load_weights(w);
        run_inputs(x, 1);
        repeat (30) @(negedge clk);   // outputs also appear skewed; check the waveform
         $finish;
        
    end
endmodule

/* verilator coverage_on */

