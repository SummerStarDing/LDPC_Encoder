module output_encoder
#(
    parameter MatSize = 10'd511,
    parameter H_Row   =  3'd2  
)
(
    input                      clk              ,
    input                      reset_n          ,
    input  [H_Row*MatSize-1:0] i_checkbit       ,
    input                      i_checkbit_valid ,
    output reg                 o_checkbit_valid ,
    output reg           [7:0] o_checkbit
);
    reg [H_Row*MatSize-1:0] checkbit;
    
    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            checkbit <= {H_Row*MatSize{1'b0}};
        end else if(i_checkbit_valid) begin
            checkbit <= i_checkbit;
        end else begin
            checkbit <= checkbit << 8;
        end
    end

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            o_checkbit <= 8'b0;
        end else begin
            o_checkbit <= checkbit[H_Row*MatSize-1 -: 8];
        end
    end

    always @ (posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            o_checkbit_valid <= 1'b0;
        end else begin
            o_checkbit_valid <= i_checkbit_valid;
        end
    end

endmodule
