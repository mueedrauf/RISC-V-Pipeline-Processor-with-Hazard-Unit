`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/23/2026 04:39:42 PM
// Design Name: 
// Module Name: MEM
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module MEM(
    input logic clk, rst,
    input logic RegWriteM, MemWriteM,
    input logic [1:0] ResultSrcM,
    input logic [31:0] ALUResultM, WriteDataM, PCPlus4M,
    input logic [4:0] RdM,
    
    output logic RegWriteW,
    output logic [1:0] ResultSrcW,
    output logic [31:0] ALUResultW, ReadDataW, PCPlus4W, 
    output logic [4:0] RDW 
    );
    
    logic MemReadM;
    logic [31:0] ReadData; 
    assign MemReadM = ~MemWriteM;
    
    Data_Mem p13(
    .clk(clk), .MemWrite(MemWriteM), .MemRead(MemReadM), .rst(rst),
    .ALUResult(ALUResultM), .WriteData(WriteDataM),
    .ReadData(ReadData)
    );
    
    always_ff @(posedge clk) begin
        if (rst) begin 
            RegWriteW <= 1'd0;
            ResultSrcW <= 2'd0;
            ALUResultW <= 32'd0;
            ReadDataW <= 32'd0;
            RDW <= 5'd0;
            PCPlus4W <= 32'd0;
        end
        else begin
            RegWriteW <= RegWriteM;
            ResultSrcW <= ResultSrcM;
            ALUResultW <= ALUResultM;
            ReadDataW <= ReadData;
            RDW <= RdM;
            PCPlus4W <= PCPlus4M;       
        
        end
    end
    
endmodule
