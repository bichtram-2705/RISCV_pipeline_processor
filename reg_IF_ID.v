module reg_IF_ID(
    input clk,
    input rst_n,
    input Stall_D,
    input [31:0] instr_F,
    input [31:0] PCPlus4_F,
    input [31:0] PC_F,
    input Flush_D,
    output reg [31:0] instr_D,
    output reg [31:0] PCPlus4_D,
    output reg [31:0] PC_D,

    input load_instr_stall
);

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        instr_D <= 0;
        PCPlus4_D <= 0;
		PC_D <= 0;
    end
    else begin
        if(!load_instr_stall) begin  
            if(Flush_E) begin       
                instr_D <= 0;
                PCPlus4_D <= 0;
		        PC_D <= 0;
            end else begin
                instr_D <= instr_F;
				PCPlus4_D <= PCPlus4_F;
				PC_D <= PC_F;
            end
        end
        else begin
            instr_D <= instr_D;
			PCPlus4_D <= PCPlus4_D;
			PC_D <= PC_D;
        end
    end
end


endmodule