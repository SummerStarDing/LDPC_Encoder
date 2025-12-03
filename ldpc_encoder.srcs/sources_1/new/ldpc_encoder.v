module ldpc_encoder
#(
    parameter MatSize = 10'd511,
    parameter H_Row   =  3'd2  ,
    parameter H_Col   =  5'd16 
)
(
    input              clk              ,
    input              reset_n          ,
    input              i_infobit_valid  ,
    input              i_infobit        ,
    output             o_checkbit_valid ,
    output     [  7:0] o_checkbit
);
    wire               infobit          ;   
    wire               change_G         ;
    wire       [  3:0] cnt_G_Row        ;
    wire       [511:0] q1, q2           ;
    wire [MatSize-1:0] g1, g2           ;    
    wire [MatSize-1:0] p1, p2           ;
    wire               i_checkbit_valid ;
    wire               rst_sraa_n       ;

    assign g1         = q1[511 -: MatSize]          ; 
    assign g2         = q2[511 -: MatSize]          ;
    assign rst_sraa_n = reset_n & ~o_checkbit_valid ;

    ROM_1 ROM_1_inst (.clka(clk), .addra(cnt_G_Row), .douta(q1));
    ROM_2 ROM_2_inst (.clka(clk), .addra(cnt_G_Row), .douta(q2));

    sraa sraa_inst_1 (.clk(clk), .rst_n(rst_sraa_n), .infobit(infobit), .change_G(change_G), .g(g1), .p(p1));
    sraa sraa_inst_2 (.clk(clk), .rst_n(rst_sraa_n), .infobit(infobit), .change_G(change_G), .g(g2), .p(p2));

    control_encoder      #(
        .MatSize          (MatSize          ),
        .G_Row            (H_Col - H_Row    ))
    control_encoder_inst  (
        .clk              (clk              ),
        .reset_n          (reset_n          ),
        .i_infobit_valid  (i_infobit_valid  ),
        .i_infobit        (i_infobit        ),
        .change_G         (change_G         ),
        .o_checkbit_valid (i_checkbit_valid ),
        .infobit          (infobit          ),
        .cnt_G_Row        (cnt_G_Row        )
    );

    output_encoder       #(
        .MatSize          (MatSize          ),
        .H_Row            (H_Row            ))
    output_encoder_inst   (
        .clk              (clk              ),
        .reset_n          (reset_n          ),
        .i_checkbit       ({p1,p2}          ),
        .i_checkbit_valid (i_checkbit_valid ),
        .o_checkbit       (o_checkbit       ),
        .o_checkbit_valid (o_checkbit_valid )
    );

endmodule
