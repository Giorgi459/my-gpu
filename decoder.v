 //decoder is shared by 4 threads in a core, it will decode a 16-bit
//instruction, so it will decide what is the instruction and what are the addresses
//of the operands, it will relay these addresses to each thread and their ALUs
//will work on corresponding values from their registers
module decoder (
    input wire clk,
    input wire [15:0] instruction,
    output reg [3:0] operation,
    output reg [3:0] operand1,
    output reg [3:0] operand2,
    output reg [3:0] rd_address
);

always @(posedge clk) begin
    operation  <= instruction[15:12];
    rd_address <= instruction[11:8];
    operand1  <= instruction[7:4];
    operand2  <= instruction[3:0];
end

endmodule
