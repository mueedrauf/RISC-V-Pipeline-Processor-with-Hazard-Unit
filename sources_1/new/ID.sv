`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/23/2026 03:24:50 PM
// Design Name: 
// Module Name: ID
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


module ID(
    input logic clk, rst, FlushE,
    input logic [31:0] InstrD,
    input logic [31:0] PCD,
    input logic [31:0] PCPlus4D,
    input logic RegWriteW,
    input logic [4:0] RDW,
    input logic [31:0] ResultW,
    output logic RegWriteE, MemWriteE, JumpE, BranchE, ALUSrcE,
    output logic [1:0] ResultSrcE, 
    output logic [2:0] ALUControlE,
    output logic [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E,
    output logic [4:0]  RdE,
    output logic [4:0]  Rs1E, Rs2E, Rs1D, Rs2D
    );
         
    logic [4:0] rs1, rs2, rd;
    logic [6:0] opcode;
    logic [2:0] func3;
    logic [6:0] func7;
    logic [11:0] imm;
    logic [19:0] imm_j;     // wire for jump imm field
    logic       RegWrite;
    logic [1:0] ImmSrc;
    logic       ALUSrc;
    logic       MemWrite;
    logic [1:0] ResultSrc;
    logic       Branch;    // same as pc source
    logic [1:0] ALUOp;
    logic [2:0] ALUControl;
    logic jump;
    
    //////////// wire for reg file
    
    logic [31:0] readData1, readData2;
   
    //////////// wire for sign extension
    
    logic [31:0] ImmExt;    //output of sign extension
 
    
    ///////// Decoder 
    
    assign Rs1D = rs1;
    assign Rs2D = rs2;
    
    
    always_ff @(posedge clk ) begin
    if (rst | FlushE) begin
        RegWriteE <= 1'd0;
        MemWriteE <= 1'd0;
        JumpE <= 1'd0;
        BranchE <= 1'd0;;
        ALUSrcE <= 2'd0;
        ResultSrcE <= 32'd0;
        ALUControlE <= 3'd0;
        RD1E <= 32'd0;
        RD2E <= 32'd0;
        PCE <= 32'd0;
        RdE <= rd;
        ImmExtE <= 32'd0;
        PCPlus4E <= 32'd0; 
        Rs1E <= 5'b0;
        Rs2E <= 5'b0;
    end
    else begin 
        RegWriteE <= RegWrite;
        MemWriteE <= MemWrite;
        JumpE <= jump;
        BranchE <= Branch;
        ALUSrcE <= ALUSrc;
        ResultSrcE <= ResultSrc;
        ALUControlE <= ALUControl;
        RD1E <= readData1;
        RD2E <= readData2;
        PCE <= PCD;
        RdE <= rd;
        ImmExtE <= ImmExt;
        PCPlus4E <= PCPlus4D;
        Rs1E <= rs1;
        Rs2E <= rs2;
    end
    
    end
    
     Decoder p5(
    .Instr(InstrD),
    .rs1(rs1), .rs2(rs2), .rd(rd),
    .opcode(opcode),
    .func3(func3), 
    .func7(func7),
    .imm(imm),
    .imm_j(imm_j)
    );      
    
    Control_Unit p6(
    .Op(opcode),
    .RegWrite(RegWrite),
    .ImmSrc(ImmSrc),
    .ALUSrc(ALUSrc),
    .MemWrite(MemWrite),
    .ResultSrc(ResultSrc),
    .Branch(Branch),
    .jump(jump),
    .ALUOp(ALUOp)
    );
    
    Reg_file p7( 
    .clk(clk),
    .rst(rst),
    .RegWrite(RegWriteW),
    .readReg1(rs1), .readReg2(rs2), .writeReg(RDW),
    .writeData(ResultW),
    .readData1(readData1),
    .readData2(readData2)
    );   
    
    sign_extender p8(
    .ImmSrc(ImmSrc),
    .imm(imm),
    .imm_j(imm_j),
    .ImmExt(ImmExt)
    );

    ALU_decoder p9 (
    .ALUOp(ALUOp),
    .func3(func3),
    .func7_5(func7[5]),
    .op5(opcode[5]),
    .ALUControl(ALUControl)
    );
    

    
    
endmodule
