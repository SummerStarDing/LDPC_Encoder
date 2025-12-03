module sraa
#(
    parameter MatSize = 10'd511
)
(
    input                    clk       ,
    input                    rst_n     ,
    input                    infobit   ,
    input                    change_G  ,
    input      [MatSize-1:0] g         ,  
    output reg [MatSize-1:0] p
);
    reg [MatSize-1:0] g_r;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            g_r <= 511'd0;
        end else if(change_G) begin
            g_r <= g;
        end else begin
            g_r <= {g_r[0],g_r[510:1]};
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            p <= 511'd0;
        end else begin
            p <= infobit ? g_r ^ p : p;
        end
    end

endmodule