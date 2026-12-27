
module alu_4bit (
    input  wire       CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY_N,
    output wire [9:0] LEDR,
    output wire [6:0] HEX0_N,
    output wire [6:0] HEX1_N,
    output wire [6:0] HEX2_N,
    output wire [6:0] HEX3_N,
    output wire [6:0] HEX4_N,
    output wire [6:0] HEX5_N
);

// INPUT SELECTION
wire [3:0] A;
wire [3:0] B;
wire [2:0] ALU_Sel;

assign A = SW[3:0];
assign B = SW[7:4];

// KEY0 TOGGLE CONTROL
reg operation_bit;

initial begin
    operation_bit = 1'b0;
end

// Toggle on every KEY0 press (active-low)
always @(negedge KEY_N[0]) begin
    operation_bit <= ~operation_bit;
end

// OPERATION SELECTION
assign ALU_Sel = {SW[9:8], operation_bit};

// ALU OUTPUT
reg [3:0] ALU_Result;
reg Carry;

always @(*) begin

    ALU_Result = 4'b0000;
    Carry = 1'b0;

    case (ALU_Sel)

        3'b000: {Carry, ALU_Result} =
                {1'b0,A} + {1'b0,B};

        3'b001: ALU_Result = A - B;

        3'b010: ALU_Result = A & B;

        3'b011: ALU_Result = A | B;

        3'b100: ALU_Result = A ^ B;

        3'b101: ALU_Result = ~A;

        3'b110: {Carry, ALU_Result} =
                {1'b0,A} + 5'b00001;

        3'b111: ALU_Result = A - 4'b0001;

        default: begin
            ALU_Result = 4'b0000;
            Carry = 1'b0;
        end

    endcase

end

// LED OUTPUT
assign LEDR[3:0] = ALU_Result;
assign LEDR[4] = Carry;
assign LEDR[9:5] = {2'b00, ALU_Sel};

// SEVEN SEGMENT DECODER
function [6:0] seg7;
    input [3:0] value;

    begin
        case (value)

            4'h0: seg7 = 7'b1000000;
            4'h1: seg7 = 7'b1111001;
            4'h2: seg7 = 7'b0100100;
            4'h3: seg7 = 7'b0110000;
            4'h4: seg7 = 7'b0011001;
            4'h5: seg7 = 7'b0010010;
            4'h6: seg7 = 7'b0000010;
            4'h7: seg7 = 7'b1111000;
            4'h8: seg7 = 7'b0000000;
            4'h9: seg7 = 7'b0010000;
            4'hA: seg7 = 7'b0001000;
            4'hB: seg7 = 7'b0000011;
            4'hC: seg7 = 7'b1000110;
            4'hD: seg7 = 7'b0100001;
            4'hE: seg7 = 7'b0000110;
            4'hF: seg7 = 7'b0001110;

            default: seg7 = 7'b1111111;

        endcase
    end
endfunction

// DISPLAY ARRANGEMENT
assign HEX0_N = seg7(ALU_Result);

assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;

assign HEX4_N = seg7(A);
assign HEX5_N = seg7(B);

endmodule
