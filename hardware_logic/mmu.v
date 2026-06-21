`timescale 1ns / 1ps

module mmu (
    input wire [15:0] va_in,
    input wire read_req,
    input wire write_req,
    
    output reg [15:0] pa_out,
    output reg page_fault,
    output reg prot_fault,
    output reg valid_trans
);

    wire [3:0]  vpn    = va_in[15:12];
    wire [11:0] offset = va_in[11:0];

    reg [6:0] page_table [0:15];

    initial begin
        page_table[0]  = 7'b1_1_1_1010; 
        page_table[1]  = 7'b1_1_0_0011; 
        page_table[2]  = 7'b0_0_0_0000; 
        page_table[3]  = 7'b1_0_1_1111; 
    end

    always @(*) begin
        pa_out      = 16'h0000;
        page_fault  = 1'b0;
        prot_fault  = 1'b0;
        valid_trans = 1'b0;
        
        if (read_req || write_req) begin
            if (page_table[vpn][6] == 1'b0) begin
                page_fault = 1'b1;
            end 
            else if ((read_req && !page_table[vpn][5]) || (write_req && !page_table[vpn][4])) begin
                prot_fault = 1'b1;
            end 
            else begin
                valid_trans = 1'b1;
                pa_out      = {page_table[vpn][3:0], offset};
            end
        end
    end

endmodule