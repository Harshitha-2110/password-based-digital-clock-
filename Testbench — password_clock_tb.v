`timescale 1ns/1ps

module password_clock_tb;

    reg clk;
    reg reset;
    reg [3:0] password;
    reg enter;

    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;
    wire access_granted;

    password_clock uut (
        .clk(clk),
        .reset(reset),
        .password(password),
        .enter(enter),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds),
        .access_granted(access_granted)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("password_clock.vcd");
        $dumpvars(0, password_clock_tb);

        clk      = 0;
        reset    = 1;
        password = 4'b0000;
        enter    = 0;

        #10;
        reset = 0;

        // Test incorrect password
        #10;
        password = 4'b0101;
        enter = 1;

        #10;
        enter = 0;

        #10;
        $display("Incorrect Password Test:");
        $display("Access Granted = %b", access_granted);

        // Test correct password
        #10;
        password = 4'b1010;
        enter = 1;

        #10;
        enter = 0;

        #20;

        $display("Correct Password Test:");
        $display("Access Granted = %b", access_granted);
        $display("Time = %02d:%02d:%02d",
                 hours, minutes, seconds);

        // Run clock
        #700;

        $display("Final Clock Time = %02d:%02d:%02d",
                 hours, minutes, seconds);

        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | Password=%b | Enter=%b | Access=%b | Clock=%02d:%02d:%02d",
                 $time, password, enter, access_granted,
                 hours, minutes, seconds);
    end

endmodule