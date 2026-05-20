`timescale 1ns/1ps

(*top*) module sevenseg (
	(* iopad_external_pin *) input nRST, 
	(* iopad_external_pin, clkbuf_inhibit *) input CLK,
	(* iopad_external_pin *) output OSC_EN,
	
	(* iopad_external_pin *) output LED0_OE,
	(* iopad_external_pin *) output LED1_OE,
	(* iopad_external_pin *) output LED2_OE,
	(* iopad_external_pin *) output LED3_OE,
	(* iopad_external_pin *) output LED4_OE,
	(* iopad_external_pin *) output LED5_OE,
	(* iopad_external_pin *) output LED6_OE,
	(* iopad_external_pin *) output LED7_OE,
	(* iopad_external_pin *) output LED8_OE,
	(* iopad_external_pin *) output LED9_OE,
	(* iopad_external_pin *) output LED10_OE,
	(* iopad_external_pin *) output LED11_OE,
	(* iopad_external_pin *) output LED12_OE,
	(* iopad_external_pin *) output LED13_OE,
	(* iopad_external_pin *) output LED14_OE,
	(* iopad_external_pin *) output LED15_OE,
	
	(* iopad_external_pin *) output LED0,
	(* iopad_external_pin *) output LED1,
	(* iopad_external_pin *) output LED2,
	(* iopad_external_pin *) output LED3,
	(* iopad_external_pin *) output LED4,
	(* iopad_external_pin *) output LED5,
	(* iopad_external_pin *) output LED6,
	(* iopad_external_pin *) output LED7,
	(* iopad_external_pin *) output LED8,
	(* iopad_external_pin *) output LED9,
	(* iopad_external_pin *) output LED10,
	(* iopad_external_pin *) output LED11,
	(* iopad_external_pin *) output LED12,
	(* iopad_external_pin *) output LED13,
	(* iopad_external_pin *) output LED14,
	(* iopad_external_pin *) output LED15
);

wire EN;
wire RST;

wire driver0;
wire driver1;
wire driver2;
wire driver3;
wire driver4;
wire driver5;
wire driver6;
wire driver7;

assign EN = 1'b1;
assign RST = !nRST;
assign OSC_EN = 1'b1;
assign LED0_OE = 1'b1;
assign LED1_OE = 1'b1;
assign LED2_OE = 1'b1;
assign LED3_OE = 1'b1;
assign LED4_OE = 1'b1;
assign LED5_OE = 1'b1;
assign LED6_OE = 1'b1;
assign LED7_OE = 1'b1;
assign LED8_OE = 1'b1;
assign LED9_OE = 1'b1;
assign LED10_OE = 1'b1;
assign LED11_OE = 1'b1;
assign LED12_OE = 1'b1;
assign LED13_OE = 1'b1;
assign LED14_OE = 1'b1;
assign LED15_OE = 1'b1;

assign LED0 = driver0;
assign LED1 = driver1;
assign LED2 = driver2;
assign LED3 = driver3;
assign LED4 = driver4;
assign LED5 = driver5;
assign LED6 = driver6;
assign LED7 = driver7;
/*
assign LED8  = driver7;
assign LED9  = driver6;
assign LED10 = driver5;
assign LED11 = driver4;
assign LED12 = driver3;
assign LED13 = driver2;
assign LED14 = driver1;
assign LED15 = driver0;
*/

/*
assign LED8  = !driver7;
assign LED9  = !driver6;
assign LED10 = !driver5;
assign LED11 = !driver4;
assign LED12 = !driver3;
assign LED13 = !driver2;
assign LED14 = !driver1;
assign LED15 = !driver0;
*/

/*
assign LED8  = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED9  = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED10 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED11 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED12 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED13 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED14 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
assign LED15 = driver0 ^ driver1 ^ driver2 ^ driver3 ^ driver4 ^ driver5 ^ driver6 ^ driver7;
*/

assign LED8  = driver0 & driver1 & driver2 & driver3 & driver4 & driver5 & driver6 & driver7;
assign LED9  = driver0 & driver1 & driver2 & driver3 & driver4 & driver5 & driver6 | driver7;
assign LED10 = driver0 & driver1 & driver2 & driver3 & driver4 & driver5 | driver6 & driver7;
assign LED11 = driver0 & driver1 & driver2 & driver3 & driver4 | driver5 & driver6 & driver7;
assign LED12 = driver0 & driver1 & driver2 & driver3 | driver4 & driver5 & driver6 & driver7;
assign LED13 = driver0 & driver1 & driver2 | driver3 & driver4 & driver5 & driver6 & driver7;
assign LED14 = driver0 & driver1 | driver2 & driver3 & driver4 & driver5 & driver6 & driver7;
assign LED15 = driver0 | driver1 & driver2 & driver3 & driver4 & driver5 & driver6 & driver7;

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(100),
	.RAMP_MULT(2)
) led0_driver (
	.i_clk(CLK),
	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver0)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(150),
	.RAMP_MULT(2)
) led1_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver1)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(225),
	.RAMP_MULT(2)
) led2_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver2)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(338),
	.RAMP_MULT(2)
) led3_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver3)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(506),
	.RAMP_MULT(2)
) led4_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver4)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(759),
	.RAMP_MULT(2)
) led5_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver5)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(1139),
	.RAMP_MULT(2)
) led6_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver6)
);

breathing_ctrl #(
	.IN_CLK_HZ(50_000_000),
	.DEPTH(8),
	.PWM_FREQ_HZ(1709),
	.RAMP_MULT(2)
) led7_driver (
  	.i_clk(CLK),
  	.i_rst(RST),
  	.i_en(EN),
  	.o_out(driver7)
);

endmodule