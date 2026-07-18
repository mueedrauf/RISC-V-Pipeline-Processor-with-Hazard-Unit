`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/23/2026 03:18:13 PM
// Design Name: 
// Module Name: Pipeline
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



module Pipeline(
    input logic clk,
    input logic rst
    );
    

    /////////// IF stage
    
    logic [31:0] PCTargetE;
    logic [31:0] InstrD;
    logic [31:0] PCD;
    logic [31:0] PCPlus4D;
    logic PCSrcE;
    logic StallF, StallD, FlushD;
    
    //ID signals wire
     
     logic RegWriteW; 
     logic [4:0] RDW; 
     logic [31:0] ResultW; 
     logic RegWriteE, MemWriteE, JumpE, BranchE, ALUSrcE;
     logic [1:0] ResultSrcE;
     logic [2:0] ALUControlE;
     logic [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E;
     logic [4:0] RdE;
     logic [4:0]  Rs1E, Rs2E, Rs1D, Rs2D;
     logic FlushE;
     
     //EX signals
     
    logic [31:0] ALUResultM, WriteDataM, PCPlus4M;
    logic [4:0] RdM;
    logic RegWriteM, MemWriteM;
    logic [1:0] ResultSrcM;
    
    logic [1:0] ForwardBE, ForwardAE;
    
    //MEM signals
    
    logic [31:0] ALUResultW, ReadDataW, PCPlus4W;
    logic [1:0] ResultSrcW; 
    
    IF Fetch(
        .clk(clk), .rst(rst), .StallF(StallF), .StallD(StallF), .FlushD(StallD),
        .PCSrcE(PCSrcE),
        .PCTargetE(PCTargetE), .InstrD(InstrD),
        .PCD(PCD), .PCPlus4D(PCPlus4D) 
        );
        
        
    ID Decode (
        .clk(clk),.rst(rst), .FlushE(FlushE),
        .InstrD(InstrD), .PCD(PCD), .PCPlus4D(PCPlus4D),
        .RegWriteW(RegWriteW), .RDW(RDW), .ResultW(ResultW),
        .RegWriteE(RegWriteE), .MemWriteE(MemWriteE), .JumpE(JumpE), .BranchE(BranchE),
        .ALUSrcE(ALUSrcE), .ResultSrcE(ResultSrcE), .ALUControlE(ALUControlE),
        .RD1E(RD1E), .RD2E(RD2E), .PCE(PCE), .RdE(RdE),
        .ImmExtE(ImmExtE),
        .PCPlus4E(PCPlus4E), .Rs1E(Rs1E), .Rs2E(Rs2E), .Rs1D(Rs1D), .Rs2D(Rs2D)
    );
       
    
    
    
    EX Execute (
        .clk(clk), .rst(rst),
        .RegWriteE(RegWriteE), .MemWriteE(MemWriteE), .JumpE(JumpE), .BranchE(BranchE),
        .ALUSrcE(ALUSrcE), .ResultSrcE(ResultSrcE), .ALUControlE(ALUControlE),
        .RD1E(RD1E), .RD2E(RD2E), .PCE(PCE), .RdE(RdE), .ImmExtE(ImmExtE),
        .PCPlus4E(PCPlus4E), .ForwardAE(ForwardAE), .ForwardBE(ForwardBE),
    
        .PCSrcE(PCSrcE),
        .RegWriteM(RegWriteM), .MemWriteM(MemWriteM), .ResultSrcM(ResultSrcM),
        .ALUResultM(ALUResultM), .WriteDataM(WriteDataM),
        .RdM(RdM), .ResultW(ResultW),
        .PCPlus4M(PCPlus4M), .PCTargetE(PCTargetE)
    );
       
    
    MEM Memory (
        .clk(clk),
        .rst(rst),
    
        .RegWriteM(RegWriteM),
        .MemWriteM(MemWriteM),
        .ResultSrcM(ResultSrcM),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM),
        .PCPlus4M(PCPlus4M),
        .RdM(RdM),
    
        .RegWriteW(RegWriteW),
        .ResultSrcW(ResultSrcW),
        .ALUResultW(ALUResultW),
        .ReadDataW(ReadDataW),
        .PCPlus4W(PCPlus4W),
        .RDW(RDW)
    );
    
    WB WriteBack (
    .ResultSrcW(ResultSrcW),
    .ALUResultW(ALUResultW),
    .ReadDataW(ReadDataW),
    .PCPlus4W(PCPlus4W),
    .ResultW(ResultW)
    );
    
    HazardUnit Hazard (
    .RegWriteW (RegWriteW),
    .RdW       (RDW),
    .RegWriteM (RegWriteM),
    .RdM       (RdM),
    .ResultSrcE0 (ResultSrcE[0]),
    .PCSrcE    (PCSrcE),
    .Rs1E      (Rs1E),
    .Rs2E      (Rs2E),
    .RdE       (RdE),
    .Rs1D      (Rs1D),
    .Rs2D      (Rs2D),

    .ForwardBE (ForwardBE),
    .ForwardAE (ForwardAE),
    .FlushE    (FlushE),
    .FlushD    (FlushD),
    .StallD    (StallD),
    .StallF    (StallF)
);
    

//    initial begin
//        ForwardAE = 2'd0;
//        ForwardBE = 2'd0;
//    end
    
endmodule
