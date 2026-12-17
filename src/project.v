`default_nettype none

module tt_um_quaarrd_alu (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  // 6-bit ALU with registered inputs and outputs
  // a = ui_in[5:0], b = uio_in[5:0], op = {ui_in[7:6], uio_in[6]}
  reg [5:0] a, b, y;
  reg [2:0] op;
  reg       zero;
  reg [5:0] r;

  always @(posedge clk) begin
    if (!rst_n) begin
      a <= 6'd0; b <= 6'd0; op <= 3'd0;
    end else begin
      a <= ui_in[5:0];
      b <= uio_in[5:0];
      op <= {ui_in[7:6], uio_in[6]};
    end
  end

  always @(*) begin
    case (op)
      3'd0: r = a + b;
      3'd1: r = a - b;
      3'd2: r = a & b;
      3'd3: r = a | b;
      3'd4: r = a ^ b;
      3'd5: r = a << 1;
      default: r = 6'd0;
    endcase
  end

  always @(posedge clk) begin
    y <= r;
    zero <= (r == 6'd0);
  end

  assign uo_out  = {1'b0, zero, y};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;
  wire _unused = &{ena, uio_in[7], 1'b0};
endmodule
