`timescale 1ns / 1ps

module mmu_tb;

    reg [15:0] va_in;
    reg read_req, write_req;

    wire [15:0] pa_out;
    wire page_fault, prot_fault, valid_trans;

    reg [47:0]  access_str;
    reg [143:0] status_str;

    mmu uut (
        .va_in(va_in), .read_req(read_req), .write_req(write_req), 
        .pa_out(pa_out), .page_fault(page_fault), .prot_fault(prot_fault), .valid_trans(valid_trans)
    );

    always @(*) begin
        if (write_req) access_str = "WRITE ";
        else if (read_req) access_str = "READ  ";
        else access_str = "NONE  ";

        if (page_fault) status_str = "[ERROR] PAGE FAULT";
        else if (prot_fault) status_str = "[ERROR] PROT FAULT";
        else if (valid_trans) status_str = "[OK] SUCCESS      ";
        else status_str = "IDLE              ";
    end

    // Using a manual print task instead of $monitor bypasses compiler errors
    task print_row;
        begin
            $display(" %4t |   16'h%h   | %s |   16'h%h    | %s", 
                     $time, va_in, access_str, pa_out, status_str);
        end
    endtask

    initial begin
        $dumpfile("waveforms/mmu_simulation.vcd");
        $dumpvars(0, mmu_tb);

        $display("=====================================================================");
        $display("                 VERILOG MMU TRANSLATION LOG                         ");
        $display("=====================================================================");
        $display(" TIME | VIRTUAL ADDR | ACCESS | PHYSICAL ADDR | SYSTEM STATUS        ");
        $display("---------------------------------------------------------------------");
        
        // --- STIMULUS ---
        va_in = 0; read_req = 0; write_req = 0; #10; print_row();
        
        va_in = 16'h0ABC; read_req = 1; write_req = 0; #10; print_row();
        
        va_in = 16'h1123; read_req = 0; write_req = 1; #10; print_row();
        
        va_in = 16'h2456; read_req = 1; write_req = 0; #10; print_row();
        
        va_in = 16'h3FFF; read_req = 0; write_req = 1; #10; print_row();

        $display("=====================================================================");
        $finish;
    end
endmodule