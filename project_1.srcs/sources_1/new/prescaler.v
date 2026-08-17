module prescaler (
    input wire clk,
    input wire rst,
    output wire [2:0] sel
);

    reg [19:0] contador;
    always @(posedge clk or posedge rst) begin
        if (rst)
            contador <= 20'd0;
        else
            contador <= contador + 1'b1;
    end

    assign sel = contador[19:17];
    
endmodule