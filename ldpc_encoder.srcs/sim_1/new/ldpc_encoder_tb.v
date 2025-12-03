`timescale 1ns / 1ps
module ldpc_encoder_tb();
reg              clk              ;
reg              reset_n          ;
reg              i_infobit_valid  ;
reg              i_infobit        ;
wire             o_checkbit_valid ;
wire     [  7:0] o_checkbit       ;

ldpc_encoder i1 (
	.clk              (clk             ),
	.reset_n          (reset_n         ),
	.i_infobit_valid  (i_infobit_valid ),
	.i_infobit        (i_infobit       ),
	.o_checkbit_valid (o_checkbit_valid),
	.o_checkbit       (o_checkbit      )
);

initial                                                
begin                                                  
	clk = 1'b1;
	reset_n = 1'b1;
	#40 reset_n = 1'b0;
	#40 reset_n = 1'b1;                                   
	$display("Running testbench");                       
end

initial
begin
	#121 i_infobit = 1'b1; 
	#20  i_infobit = 1'b0;
	#12000 i_infobit = 1'b1; 
	#200  i_infobit = 1'b0; 

	#130860 i_infobit = 1'b0;

	#60 i_infobit = 1'b0; 
	#20  i_infobit = 1'b0; 
	#12000 i_infobit = 1'b1; 
	#200 i_infobit = 1'b0;
end


initial
begin
	i_infobit_valid = 1'b0; 
	#121
    i_infobit_valid = 1'b1; 
	#143080 
	i_infobit_valid = 1'b0; 
	#60
    i_infobit_valid = 1'b1; 
	#143080 
	i_infobit_valid = 1'b0;
end

always                                                     
begin                                                  
#10 clk = !clk;                                                           
end          


endmodule
