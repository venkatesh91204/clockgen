`timescale 1ns / 1ps

module uart_tb();
reg clk1;
reg clk2;
reg rst1;
reg rst2;
reg wen1;
reg ren2;
reg rst_c_tx;
reg rst_c_rx;
reg tx_ready;
wire clocktx;
wire clockrx;
reg [7:0]data;
wire serial;
wire [7:0]rxdata;
wire [10:0]rxseq;
wire enable;
top uut(.clk_tx(clk1),
.clk_rx(clk2),
.rst_c_tx(rst_c_tx),
.rst_c_rx(rst_c_rx),
.rst1(rst1),
.rst2(rst2),
.txbaud(clocktx),
.rxbaud(clockrx),
.wen1(wen1),.ren2(ren2),
.indata(data),
.tx_ready(tx_ready),
.serial(serial),
.rxdata(rxdata),
.rxseq(rxseq),
.enable(enable)
);

initial begin clk1=0;
forever #5 clk1 = ~clk1;   
  end
initial begin clk2=0;#159;
forever #10 clk2 = ~clk2; 
end

initial begin
rst1=0;
wen1=0;
rst2=0;
ren2=0;
rst_c_tx=0;
rst_c_rx=0;
#1000;
rst_c_tx=1;
rst_c_rx=1;
tx_ready<=0;
#60000;

rst1=1;
rst2=1;
//@(posedge clocktx); wen1<=1;
#60000;
rst1=1;
rst2=1;
#60000;
rst1=1;
rst2=1;
wen1=0;
#60042;
//tx_ready<=1;
wen1<=1;

data=8'd100;#5;
wen1=0;#5;wen1=1;
data=8'd101;#5;
wen1=0;
#5;wen1=1;
data=8'd102;#5;
wen1=0;#5;
wen1=1;
data=8'd103;#5;
wen1=0;

tx_ready<=1;
//ren2=1;
#100;
ren2=0;
#8905010;
ren2=1;
#60;
ren2=0;
rst1=1;#942681;

//rst1=0;
#4562600;
rst1=1;
//wen1=1;
#5;

data=8'b00000110;#9000000;
#5;
wen1=0;
  $dumpfile("uart_tb.vcd");
  $dumpvars(0,uart_tb);
  //#100000 $finish();
end
endmodule
