module reg_EX_MEM(
    input clk, 
    input rst_n,
    input [6:0] opcode_E, 
 	input [6:0] funct7_E,
 	input [2:0] funct3_E,
 	input RegWrite_E,
 	input [1:0] ResultSrc_E,
 	input MemWrite_E,
 	input signed [31:0] ALUResult_E,
 	input [31:0] RD_E,
 	input [31:0] PCPlus4_E,
 	input [31:0] WriteData_E,
 	//input [3:0] write_type_E,
 	//input [31:0] calc_result_E,

    output reg [6:0] opcode_M, 
 	output reg [6:0] funct7_M,
 	output reg [2:0] funct3_M,
 	output reg RegWrite_M,
 	output reg [1:0] ResultSrc_M,
 	output reg MemWrite_M,
 	output reg signed [31:0] ALUResult_M,
 	output reg [31:0] RD_M,
 	output reg [31:0] PCPlus4_M,
 	output reg [31:0] WriteData_M,
 	//output reg [3:0] write_type_M,
 	//output reg [31:0] calc_result_M,
 	input load_instr_stall
);

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
 		opcode_M <= 0;
 		funct7_M <= 0;
 		funct3_M <= 0; 
 		RegWrite_M <= 0;
 		ResultSrc_M <= 0;
 		MemWrite_M <= 0;
 		ALUResult_M <= 0;
 		RD_M <= 0;
 		PCPlus4_M <= 0;
 		WriteData_M <= 0;
 		//write_type_M <= 0;
 		//calc_result_M <= 0;
 	end 
    else begin
       if (!load_instr_stall) begin
            opcode_M <= opcode_E;
 			funct7_M <= funct7_E;
 			funct3_M <= funct3_E;
 			RegWrite_M <= RegWrite_E;
 			ResultSrc_M <= ResultSrc_E;
 			MemWrite_M <= MemWrite_E;
 			ALUResult_M <= ALUResult_E;
 			RD_M <= RD_E;
 			PCPlus4_M <= PCPlus4_E;
 			WriteData_M <= WriteData_E;
 			//write_type_M <= write_type_E;
 			//calc_result_M <= calc_result_E;	
       end  else begin
            opcode_M <= opcode_M;
 			funct7_M <= funct7_M;
 			funct3_M <= funct3_M;
 			RegWrite_M <= RegWrite_M;
 			ResultSrc_M <= ResultSrc_M;
 			MemWrite_M <= MemWrite_M;
 			ALUResult_M <= ALUResult_M;
 			RD_M <= RD_M;
 			PCPlus4_M <= PCPlus4_M;
 			WriteData_M <= WriteData_M;
 			//write_type_M <= write_type_M;
 			//calc_result_M <= calc_result_M;
       end
    end
end

endmodule