module alu_8_bit(
    input wire [7:0] a,   // 8-bit operand a
    input wire [7:0] b,   // 8-bit operand b
    input wire[2:0] sel,  // 3-bit select signal to choose the operation
    output reg [7:0] result,   // 8-bit result of the operation 
    output wire zero,          // Zero flag: 1 if result is zero, else 0
    output reg carry_out,      // Carry-out flag: 1 if there's a carry out from addition, else 0
    output wire negative       // Negative flag: 1 if result is negative, else 0
);
wire [8:0] add_temp;  // Temporary 9-bit wire to hold the result of addition (to capture carry out)
assign add_temp = {1'b0, a} + {1'b0, b};
// combinational ALU logic
always @(*) begin
 //default assignments prevent latches   
result = 8'b0000_0000;
carry_out = 1'b0;

case(sel)
3'b000:begin 
    // Addition operation with carry-out handling
result = add_temp[7:0];
carry_out = add_temp[8];
end
3'b001:
begin 
    // Subtraction operation
result = a - b;
end
3'b010:
begin 
    // Bitwise AND operation
result = a&b;
end
3'b011:
begin
    // Bitwise OR operation
result = a|b;
end
3'b100:
begin
    // Bitwise XOR operation
result = a^b;
end 
3'b101:
begin
    // Bitwise NOT operation (unary operation on a)
result = ~a;
end
3'b110:
begin 
    // Right shift operation
result = a >>1;
end
3'b111:
begin 
    // Left shift operation
result = a << 1 ;
end 
//default case to handle unexpected sel values

default : result = 8'b0000_0000;
endcase 
end 
// statements to assign the zero and negative flags based on the result
assign zero = (result == 8'b0000_0000);
assign negative = result[7];
endmodule