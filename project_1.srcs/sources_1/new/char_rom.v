module char_rom(
    input wire [2:0] sel,
    output reg[6:0] seg
);
    
    always @(*) begin
        case (sel)
            3'd0: seg=7'b1000001;//V
            3'd1: seg=7'b1111001;//I
            3'd2: seg=7'b1000110;//C
            3'd3: seg=7'b0000110;//E
            3'd4: seg=7'b1001000;//N
            3'd5: seg=7'b0000111;//t
            3'd6: seg=7'b0000110;//E
            default: seg=7'b1111111;
        endcase
    end
    
endmodule
