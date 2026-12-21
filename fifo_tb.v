module fifo_tb;
reg clk, rst_n, wr_en, rd_en;
reg [7:0] data_in;
wire empty, full;
wire [7:0] data_out;

fifo DUT (
    .clk(clk),
    .rst_n(rst_n),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .empty(empty),
    .full(full),
    .data_out(data_out)
);

always #5 clk = ~clk;
 
task initilize; begin
{clk, wr_en, rd_en, data_in} = 0;
end
endtask 

 task reset; begin 
@(negedge clk)
rst_n = 1'b0;
repeat (2) @(negedge clk);
rst_n = 1'b1;
end
endtask 

task write (input [7:0] data); begin 
@(negedge clk)
wr_en = 1'b1;
data_in = data;
@(negedge clk)
wr_en = 1'b0;
end 
endtask

task read; begin
@(negedge clk)
rd_en = 1'b1;
@(negedge clk)
rd_en = 1'b0;
end 
endtask

reg [5:0]i;
reg [4:0]j;
initial begin 
initilize;
reset;

fork 
    begin // write operation
for (i=0; i<32; i = i+1)begin
     write ($random);
end 
end  
//
begin // read operation 
repeat(2) @(negedge clk);
for (j = 0; j<16; j= j+1) begin
read;
end
end //
join 
#100 $finish;
end 
endmodule 
