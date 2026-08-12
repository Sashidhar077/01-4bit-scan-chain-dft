module scan_chain_4bit (
    input  wire       clk,
    input  wire       reset,
    input  wire       scan_enable,
    input  wire       scan_in,
    input  wire [3:0] data_in,

    output wire       scan_out,
    output reg  [3:0] q
);

always@(posedge clk or posedge reset) begin 
        if (reset) begin
            q <= 4'b0000;
        end
        else if(scan_enable) begin
            //scan mode
            q <= scan_in;
            q[1] <= q[0];
            q[2] <= q[1];
            q[3] <= q[2];

        end
        else begin
            //normal functional mode
            q <= data_in;

        end
end

    assign scan_out = q[3];
endmodule