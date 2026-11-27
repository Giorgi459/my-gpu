module program_memory( //this module will read 256 16-bit lines from a file\
//a load them into 256 registers, PC will fetch the program according to an address
//so an 8 bit input for address is needed, which will output them 16-bit instruction at
//that address
//each core , which contains 4 threads, will have 1 instruction, since each thread
//in a core works on one and the same instruction, just different data 
    input [7:0] program_address,
    output reg [15:0] instruction

);

reg [15:0] program_memory [0:255];

initial begin
    $readmemb("program.mem", program_memory);
end

always @(*) begin
    instruction = program_memory[program_address];
    
end

endmodule