`timescale 1ns / 1ps

module tb_top_display();

    reg clk;
    reg rst;
    
    wire [7:0] an;
    wire [6:0] seg;
    
    top_display dut(
        .clk(clk),
        .rst(rst),
        .an(an),
        .seg(seg)
    ); 

    always #5 clk = ~clk; // 100M = 10n, 5n+5n=10n
    
    initial begin
        clk=0;
        rst=1;
        #100;
        rst=0;
        #5000000;
        $stop;
    end

endmodule
