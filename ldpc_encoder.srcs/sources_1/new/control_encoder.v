module control_encoder
#(
    parameter MatSize = 10'd511,
    parameter G_Row   =  5'd14 
)
(
    input            clk              ,
    input            reset_n          ,
    input            i_infobit_valid  ,
    input            i_infobit        ,
    output reg       change_G         ,
    output reg       o_checkbit_valid ,
    output reg       infobit          ,
    output reg [3:0] cnt_G_Row     
);
    reg [9:0] cnt_MatSize        ;
    reg       infobit_1          ;
    reg       infobit_2          ;  
    reg       o_checkbit_valid_1 ;  
    reg       o_checkbit_valid_2 ; 
    reg       o_checkbit_valid_3 ;    

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            change_G <= 1'b0;
        end else if(cnt_MatSize == 10'd1) begin
            change_G <= 1'b1;
        end else begin
            change_G <= 1'b0;
        end
    end

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            cnt_MatSize <= 10'd0;
        end else if(cnt_MatSize == MatSize - 1) begin
            cnt_MatSize <= 10'd0;
        end else if(i_infobit_valid) begin
            cnt_MatSize <= cnt_MatSize + 1'b1;
        end else begin
            cnt_MatSize <= cnt_MatSize;
        end
    end 

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            cnt_G_Row <= 6'd0;
        end else if(cnt_MatSize == MatSize - 1) begin
            if(cnt_G_Row == G_Row - 1) begin
                cnt_G_Row <= 6'd0;
            end else begin
                cnt_G_Row <= cnt_G_Row + 1'b1;
            end
        end else begin
            cnt_G_Row <= cnt_G_Row;
        end
    end

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            o_checkbit_valid_1 <= 1'b0;
            o_checkbit_valid_2 <= 1'b0;
            o_checkbit_valid_3 <= 1'b0;
            o_checkbit_valid   <= 1'b0;
        end else begin
            o_checkbit_valid_1 <= cnt_MatSize == MatSize - 1 & cnt_G_Row == G_Row - 1;
            o_checkbit_valid_2 <= o_checkbit_valid_1;
            o_checkbit_valid_3 <= o_checkbit_valid_2;
            o_checkbit_valid   <= o_checkbit_valid_3;
        end
    end

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            infobit_1 <= 1'b0;
            infobit_2 <= 1'b0;
            infobit   <= 1'b0;
        end else begin
            infobit_1 <= i_infobit_valid & i_infobit;
            infobit_2 <= infobit_1;
            infobit   <= infobit_2;
        end
    end

endmodule
