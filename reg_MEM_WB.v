module reg_MEM_WB(
    input clk,
	input rst_n,
    input [6:0] opcode_M, 
	input [2:0] funct3_M,
	input RegWrite_M,
	input [1:0] ResultSrc_M,
	input [31:0] RD_M,
	input [31:0] calc_result_M,
	input [31:0] ReadData_M,
	input [31:0] PCPlus4_M,

	output reg RegWrite_W,
	output reg [1:0] ResultSrc_W,
	output reg [31:0] RD_W,
	output reg [31:0] calc_result_W,
	output reg [31:0] ReadData_W,
	output reg [31:0] PCPlus4_W,
	input load_instr_stall
);

always @ (posedge clk or negedge rst_n) begin
    if (!rst_n) begin
		RegWrite_W <= 0;
		ResultSrc_W <= 0;
		RD_W <= 0;
		calc_result_W <= 0;
		ReadData_W <= 0;
		PCPlus4_W <= 0;
    end
    else begin
        // if (opcode_M == 7'b0000011) begin
        //         case (funct3_M)
        //             3'b000: ReadData_W <= {{24{ReadData_M[7]}}, ReadData_M[7:0]}; 	// LB
        //             3'b001: ReadData_W <= {{16{ReadData_M[15]}}, ReadData_M[15:0]}; // LH
        //             3'b010: ReadData_W <= ReadData_M; 								// LW
        //             3'b100: ReadData_W <= {24'b0, ReadData_M[7:0]}; 				// LBU
        //             3'b101: ReadData_W <= {16'b0, ReadData_M[15:0]}; 				// LHU
        //             default: ReadData_W <= ReadData_M;
        //         endcase			
        // end else begin
            ReadData_W <= ReadData_M;
        //end

        calc_result_W <= calc_result_M;
        PCPlus4_W <= PCPlus4_M;


        if (!load_instr_stall) begin   //không dừng
                rd_W <= rd_M;
                RegWrite_W <= RegWrite_M;
                ResultSrc_W <= ResultSrc_M;
                calc_result_W <= calc_result_M;
            end else begin  //giữ nguyên
                rd_W <= rd_W;
                RegWrite_W <= 0;  //không ghi reg khi stall
                ResultSrc_W <= ResultSrc_W;
                calc_result_W <= calc_result_W;
            end

    end 
end

endmodule