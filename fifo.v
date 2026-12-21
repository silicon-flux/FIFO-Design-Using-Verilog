module fifo (input clk, rst_n, wr_en, rd_en,
             input [7:0]data_in,
             output empty, full,
             output reg [7:0] data_out);

reg [7:0] mem [15:0]; // reg [width] mem [depth];
reg [4:0] wr_ptr, rd_ptr; // for a 16-depth FIFO, pointers are often 5 bits because the extra bit helps distinguish                                full and empty conditions.
reg [4:0] i;

// write operation 

always @(posedge clk or negedge rst_n) begin 
if (!rst_n) begin 
wr_ptr <= 5'b0;
for (i=0; i<16; i= i+1) begin 
mem [i] <= 8'b0;
end 
end 
else begin
	if (wr_en && !full) begin
	mem [wr_ptr] <=	data_in;
	wr_ptr <= wr_ptr + 1'b1;
end
end 
end 

// Read opearation 

always @(posedge clk or negedge rst_n) begin 
	if (! rst_n) begin 
		rd_ptr <= 5'b0;
		data_out <= 8'b0;
	end 
	else begin 
		if (rd_en && !empty)begin 
			data_out <= mem [rd_ptr];
			rd_ptr <= rd_ptr + 1'b1;
		end 
		else 
			rd_ptr <= rd_ptr; // It means the read pointer keeps its previous value.
	end 
end 

assign full = ((wr_ptr [4] != rd_ptr [4]) && (wr_ptr [3:0] == rd_ptr [3:0]))? 1'b1 : 1'b0; // Ternary Operator

assign empty = (wr_ptr == rd_ptr)? 1'b1 : 1'b0;


endmodule
