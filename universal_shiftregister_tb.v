module universal_shiftregister_tb;

parameter width = 4;

reg clk,rst;
reg [1:0] opcode;
reg [width-1:0] P_in;
reg SR_in;
reg SL_in;

wire S_out;
wire [width-1:0] P_out;

universal_shiftregister #(width) dut(clk,rst,opcode,P_in,SR_in,SL_in,S_out,P_out);

initial begin 
    {clk,P_in,SL_in,SR_in} = 0;
end

initial begin 
    forever #5 clk = ~clk;
end

initial begin 
    $dumpfile("universal_shiftregister.vcd");
    $dumpvars(0,universal_shiftregister_tb);
    $monitor("t=%t clk=%b rst=%b opcode=%b P_in=%h SR_in=%b SL_in=%b S_out=%b P_out=%h",$time,clk,rst,opcode,P_in,SR_in,SL_in,S_out,P_out);
end

initial begin 
    rst = 1'b1;
    #10 rst = 1'b0;
    opcode = 2'b11;
    P_in = $urandom;
    @(negedge clk) P_in = $urandom;
    @(negedge clk) P_in = $urandom;
    @(negedge clk) P_in = {width{1'b0}};
    @(negedge clk) opcode = 2'b01;
    @(negedge clk) SR_in = 1'b1;
    @(negedge clk) SR_in = 1'b1;
    @(negedge clk) rst = 1'b1;
    @(negedge clk) rst = 1'b0;
    @(negedge clk) SR_in = 1'b0;
    @(negedge clk) SR_in = 1'b1;
    @(negedge clk) SR_in = 1'b0;
    @(negedge clk) opcode = 2'b00;
    @(negedge clk) opcode = 2'b10;
    @(negedge clk) SL_in = 1'b1;
    @(negedge clk) SL_in = 1'b1;
    @(negedge clk) SL_in = 1'b0;
    @(negedge clk) SL_in = 1'b1;
    @(negedge clk) SL_in = 1'b0;
    @(negedge clk) opcode = 2'bz1;
    #41 $finish;
end

endmodule