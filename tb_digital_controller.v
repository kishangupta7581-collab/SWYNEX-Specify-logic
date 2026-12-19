`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer errors = 0;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_y(output_y)
    );

    task check;
        input r, e, a, b, expected;
        begin
            reset=r; enable=e; input_a=a; input_b=b;
            #1;
            $display("reset=%b enable=%b A=%b B=%b expected=%b observed=%b",
                     r,e,a,b,expected,output_y);
            if (output_y !== expected) errors = errors + 1;
        end
    endtask

    initial begin
        check(0,1,1,1,1); // normal active case
        check(0,0,1,1,0); // disabled
        check(1,1,1,1,0); // reset asserted
        check(0,1,1,0,0); // input B low
        if (errors == 0) $display("RTL_SIMULATION_PASS");
        else $display("RTL_SIMULATION_FAIL errors=%0d", errors);
        $finish;
    end
endmodule
