// typedef struct packed{
//     logic[9:0] mantissa;
//     logic[4:0] exponent;
//     logic sign_bit;

// }float16;
// typedef struct packed {
//     logic[2:0] mantissa;
//     logic[3:0] exponent;
//     logic sign_bit;

// }float8;

// import float_pkg::*
// typedef struct packed{
//     logic[9:0] mantissa;
//     logic[4:0] exponent;
//     logic sign_bit;

// }float16;
// typedef struct packed {
//     logic[2:0] mantissa;
//     logic[3:0] exponent;
//     logic sign_bit;

// }float8;

module float_conversion
  import float_pkg::*;
(

    input logic[7:0] f8_in,
    output logic[15:0] f16_out,
    input logic[15:0] f16_in,
    output logic[7:0] f8_out
);

float8 f8; 
assign f8 = f8_in;
float16 f16; 
assign f16 = f16_in;
float8 f8o ;
float16 f16o ;
assign f8_out = f8o;
assign f16_out = f16o;


assign f8o.exponent = f16.exponent[3:0];
assign f8o.mantissa = f16.mantissa[9:7];
assign f8o.sign_bit = f16.sign_bit;

assign  f16o.exponent =  {1'b0, f8.exponent};
assign f16o.mantissa = f8.mantissa <<7;
assign f16o.sign_bit= f8.sign_bit;

endmodule
