`timescale 1ns / 1ps

module txbaudgen(input rst1,input txclk,output reg txbaud);
localparam count=5208;
reg[15:0] i;
always@(posedge txclk or negedge rst1)
begin
if (!rst1) begin i<=0;txbaud<=0;end
else if(i<count-1) i<=i+1;
else begin 
i<=0;
txbaud<=~txbaud;
end
end
endmodule
