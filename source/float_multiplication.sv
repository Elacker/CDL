// typedef struct{
//     logic[9:0] manstissa;
//     logic[4:0] exponent;
//     logic sign_bit;

// }float16;
// typedef struct{
//     logic[2:0] mantissa;
//     logic[3:0] exponent;
//     logic sign_bit;

// }float8;

module float_multiplication 
import float_pkg::*;(
input logic[15:0] in1,
input logic[15:0] in2,
output logic[15:0] out
); 
    // logic[63:0] s2, s3, s4;
    logic[15:0]   si1, si2;
    // logic[3:0] loc;
    // logic[15:0] f1,  f2, fout;
    /* verilator lint_off UNUSEDSIGNAL */
    /* verilator lint_off UNDRIVEN */
    float16 s1, s2, s3, s4, fout, f1, f2,si3;
    /* verilator lint_on UNUSEDSIGNAL */
    /* verilator lint_on UNDRIVEN */
    // logic[4:0] big_base, small_base, exp_adjust;
    assign f1= in1;
    assign f2  = in2;
    assign out = fout;
    // assign 
/* verilator lint_off PINMISSING */
    // float_conversion fc1(.f16_in(fout), .f8_out(out));
    // float_conversion fc2(.f8_in(in2), .f16_out(f2));
    /* verilator lint_on PINMISSING */
    // float_addition_16 add1(s1,  s21, si1);
    // float_addition_16 add2(si1, s31,  si2);
    // float_addition_16 add3(si2, s41,  si3);
    // first_one fo1(s4, loc);
     
    float_addition_16 add1(s1,  s2, si1);
    float_addition_16 add2(si1, s3,  si2);
    float_addition_16 add3(si2, s4,  si3);
    
    always_comb begin 
         fout=0;
         s1= 0;
         s2 =0;
         s3=0;
         s4=0;

    // handle edge cases (maybe think if 0 works in every scenario)
        if(f1.exponent == 5'b11111 || f2.exponent== 5'b11111) begin
            fout.exponent = 5'b11111;
            //infinity case everything multiplied by infinity is infinity
            if (f1.exponent == 5'd15 && f1.mantissa == 0 || f2.exponent == 5'd5  && f2.mantissa==0) begin 
                fout.mantissa =0;
            end
            // NaN case (everything multiplied by NaN is NaN)
            if(f1.exponent == 5'd15 && f1.mantissa != 0 || f2.exponent ==5'd15&& f2.mantissa!=0)begin 
                fout.mantissa =1;
            end
        end
        
        else begin 
            s1.sign_bit = 0;
            s1.mantissa=0;
            s1.exponent=0;

            s2.sign_bit = 0;
            s2.exponent = 0;
            s2.mantissa = 0;

            s3.sign_bit =0;
            s3.exponent  =0;
            s3.mantissa =0;

            s4.sign_bit =0;
            s4.exponent  =0;
            s4.mantissa =0;

            s1.exponent= f1.exponent  + f2.exponent; //exp1*exp2, no mantissa because both are exponentsa and mean 0
            // s2 = f1.mantissa << f2.exp; //m1*exp2
            s3.exponent = f1.exponent;
            // if(f1.exponent > f2.exponent)begin
             s3.mantissa= f2.mantissa;
             s2.mantissa  =f1.mantissa;
            // // end else begin
            //  s3.mantissa= f2.mantissa;
            //  s2.mantissa  f1.mantissa>> (f1.exponent-f2.exponent);
            // end
            
            // f1.mantissa << f1.exp; //m2*exp1

            s2.mantissa = f1.mantissa;
            s2.exponent =  f2.exponent+(f1.exponent-1);

            s3.mantissa = f2.mantissa;
            s3.exponent =  f1.exponent+(f2.exponent-1);

            s4.exponent = f2.exponent +f1.exponent;
            // s4.mantissa
            // ////(exp1 + mantissa1)*(exp2 +mantissa2)
            // //exp1*exp2  + mantissa1*exp2+mantissa2*exp1+m1*2
            

            fout.mantissa = si3.mantissa;
            fout.exponent = si3.exponent;
            fout.sign_bit = f1.sign_bit^f2.sign_bit;
            // if(f1.exponent > f2.exponent) begin 
            //     s2 = s2 << (f1.exp-f2.exp);//convert mantissa to lower float's exponent base
            //     big_base= f1.exp;
            //     small_base =  f2.exp;
            //     s4 = f1.mantissa * (f2.mantissa << (f2.exp-f1.exp)); //mantissa *mantissa
            // end
            // else begin 
            //     s3 = s3 << (f2.exp-f1.exp);//convert mantissa to lower float's exponent base
            //     big_base  = f2.exp;
            //     small_base = f1.exp;
            //     s4 = f1.mantissa *(f2.mantissa << (f2.exp -f1.exp)); //mantisssa *mantissa

            // end
            // // convert to exp1*exp2 basis
            // s21 = 
            // // convert to exp1*exp2 basis
            // total_sum = si3>> (2*small_base +big_base);
            // // find first instance where a one happens (look at first_one)
            //  out =0;
            //  loc =0;
            // for(int i = 0; i <15;i++)begin 
            //     if(s4[i] ==1) begin 
            //         loc= i;
            //     end
            // end
            // if (loc > 10) begin  //10 is # of mantissa bits
            //     exp_adjust= loc - 10;
            // end
            // out.exponent =  s1 +exp_adjust;
            // out.mantissa  = total_sum >>exp_adjust;
            // out.sign_bit  = ~(f1.sign_bit^f2.sign_bit);
        end
    end

endmodule


// module first_one(
// input logic [15:0] in;
// output logic[3:0] out;
// );
// always_comb begin 
//     out =0;
//     for(int i = 0; i <15;i++)begin 
//         if(in[i] ==1) begin 
//             out= i;
//         end
//     end
// end



// endmodule
