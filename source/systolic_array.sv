`timescale 1ns / 10ps

// includse the registers;
module systolic_array (
input logic load,
input logic[63:0] inputs,
input logic clk,
input logic n_rst,
output logic[63:0] outputs
);

logic [7:0] x [8][9];
// logic [7:0] n_x [8][8];
logic [7:0] weights [8][8];
logic [7:0] n_weights [8][8];


// there should 9 columns, 8 for the perceptrons, 1 for the inputs column
generate
    genvar col, row,ps;
//     input logic[7:0]  x,
// input logic[7:0] previous_sum,
// input logic[7:0] weight,t
// input logic load,
// output logic[7:0] out
    for( col =1; col< 9; col++) begin

        for( row = 0 ; row<8; row++) begin:gen_stages
            // r = row;
            if(row!=0)  begin : gen_ps1
                assign ps = {24'b0,x[row-1][col]};
            end else  begin : gen_ps2
                assign ps=0;
            end
            
            perceptron pn(.x(x[row][col-1]),.previous_sum(ps[7:0]), .weight(weights[row][col-1]), .out(x[row][col]),.*);
        end
    end

endgenerate

always_ff @(posedge clk , negedge n_rst)begin 
    if(!n_rst)begin 
        for(int i =0; i < 8; i++)begin
            for(int j =0; j < 8; j++)begin
             weights[i][j] <=0;
            end
        end
        
    end begin 
        weights <=n_weights;
    end

end

always_comb begin 
    // load rows
    n_weights = weights;
    if(!load) begin 
        // enable = 1;
        // access all the rows
        for(int i= 0; i < 8; i++)begin
         x[i][0] = inputs[i*8+:8];
         n_weights[i] = weights;
        end
        
    end else begin 
        // enable =0; //disable perceptron from moving 
        for(int i  =0; i < 8; i++) begin
         n_weights[i] = {inputs[i*8+:8], weights[i][0:6]};
         x[i][0] =0;
        end

    end
    outputs = {x[7][0],x[7][1],x[7][2],x[7][3],x[7][4],x[7][5],x[7][6],x[7][7]} ;

end


endmodule

