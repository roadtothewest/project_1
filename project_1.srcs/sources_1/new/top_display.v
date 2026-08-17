module top_display (
    input wire clk,
    input wire rst,
    output wire [7:0] an,
    output wire [6:0] seg
);

    wire [2:0] sel_wire;
    
    prescaler _prescaler(
        .clk(clk),
        .rst(rst),
        .sel(sel_wire)
    );
    
    anode_decoder _anode_decoder(
        .sel(sel_wire),
        .an(an)
    );
    
    char_rom _char_rom(
        .sel(sel_wire),
        .seg(seg)
    );

endmodule