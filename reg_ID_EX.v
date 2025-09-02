module reg_ID_EX(
    input clk,
    input rst_n,
    input [6:0] opcode_D,
    input [6:0] funct7_D,
    input [2:0] funct3_D,
    input Flush_E,
    input RegWrite_D,
    input [1:0] ResultSrc_D,
    input MemWrite_D,
    input Jump_D,
    input Branch_D,
    input [2:0] ALUControl_D,
    input ALUSrc_D,
    input [31:0] RS1_D,
    input [31:0] RS2_D,
    input [31:0] RD_D,
    input [31:0] RD1_D,
    input [31:0] RD2_D,
    input [31:0] ImmExt_D,
    input [31:0] PCPlus4_D,
    input [31:0] PC_D,
    input [31:0] PCSrc_D,
    //input ALUResultSrc_D,

    output reg [6:0] opcode_E,
    output reg [6:0] funct7_E,
    output reg [2:0] funct3_E,
    output reg RegWrite_E,
    output reg [1:0] ResultSrc_E,
    output reg [31:0] ResultSrc_E_q,
	output reg [31:0] ResultSrc_E_q2,
    output reg MemWrite_E,
    output reg Jump_E,
    output reg Branch_E,
    output reg [2:0] ALUControl_E,
    output reg ALUSrc_E,
    output reg [31:0] RS1_E,
    output reg [31:0] RS2_E,
    output reg [31:0] RD_E,
    output reg [31:0] RD1_E,
    output reg [31:0] RD2_E,
    output reg [31:0] ImmExt_E,
    output reg [31:0] PCPlus4_E,
    output reg [31:0] PC_E,
    output reg [31:0] PCSrc_E,
    //output reg ALUResultSrc_E,

    input load_instr_stall
);

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        opcode_E <= 0;
        funct7_E <= 0;
        funct3_E <= 0;
        RegWrite_E <= 0;
        ResultSrc_E <= 0;
        MemWrite_E <= 0;
        Jump_E <= 0;
        Branch_E <= 0;
        ALUControl_E <= 0;
        ALUSrc_E <= 0;
        RS1_E <= 0;
        RD2_E <= 0;
        ImmExt_E <= 0;
        PCPlus4_E <= 0;
        PC_E <= 0;
        PCSrc_E <= 0;
        // //ALUResultSrc_E <= 0;
    end
    else begin
        if(!load_instr_stall) begin  // không stall
            if(!Flush_E) begin       // không flush
                opcode_E <= opcode_D;
			    funct7_E <= funct7_D;
			    funct3_E <= funct3_D; 
                RegWrite_E <= RegWrite_D;
                ResultSrc_E <= ResultSrc_D;
                MemWrite_E <= MemWrite_D;
			    Jump_E <= Jump_D;
			    Branch_E <= Branch_D;
			    ALUControl_E <= ALUControl_D;
                ALUSrc_E <= ALUSrc_D;
                RS1_E <= RS1_D;
                RD2_E <= RD2_D;
                ImmExt_E <= ImmExt_D;
                PCPlus4_E <= PCPlus4_D;
                PC_E <= PC_D;
                PCSrc_E <= PCSrc_D;
                //ALUResultSrc_E <= ALUResultSrc_D;
            end
            else begin
                opcode_E <= 0;
                funct7_E <= 0;
                funct3_E <= 0;
                RegWrite_E <= 0;
                ResultSrc_E <= 0;
                MemWrite_E <= 0;
                Jump_E <= 0;
                Branch_E <= 0;
                ALUControl_E <= 0;
                ALUSrc_E <= 0;
                RS1_E <= 0;
                RD2_E <= 0;
                ImmExt_E <= 0;
                PCPlus4_E <= 0;
                PC_E <= 0;
                PCSrc_E <= 0;
                // //ALUResultSrc_E <= 0;
            end 
        end else begin   //co hazard, dung lai 1 chu ki
                opcode_E <= opcode_E;
			    funct7_E <= funct7_E;
			    funct3_E <= funct3_E; 
                RegWrite_E <= RegWrite_E;
                ResultSrc_E <= ResultSrc_E;
                MemWrite_E <= MemWrite_E;
			    Jump_E <= Jump_E;
			    Branch_E <= Branch_E;
			    ALUControl_E <= ALUControl_E;
                ALUSrc_E <= ALUSrc_E;
                RS1_E <= RS1_E;
                RD2_E <= RD2_E;
                ImmExt_E <= ImmExt_E;
                PCPlus4_E <= PCPlus4_E;
                PC_E <= PC_E;
                PCSrc_E <= PCSrc_E;
                //ALUResultSrc_E <= ALUResultSrc_E;
        end 
    end
end 
always @(posedge clk or negedge rst_n) begin   //giữ cho tín hiệu điều khiển không bị lệch pha so với dữ liệu
    if (~rst_n) begin
    	   ResultSrc_E_q <= 0;
    	   ResultSrc_E_q2 <= 0;
    	end else begin
    	   ResultSrc_E_q <= ResultSrc_E;
    	   ResultSrc_E_q2 <= ResultSrc_E_q;
    	end
end 

endmodule