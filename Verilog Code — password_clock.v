module password_clock (
    input        clk,
    input        reset,
    input  [3:0] password,
    input        enter,
    output reg [4:0] hours,
    output reg [5:0] minutes,
    output reg [5:0] seconds,
    output reg       access_granted
);

    parameter [3:0] CORRECT_PASSWORD = 4'b1010;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            hours          <= 5'd0;
            minutes        <= 6'd0;
            seconds        <= 6'd0;
            access_granted <= 1'b0;
        end
        else begin

            // Password verification
            if (enter) begin
                if (password == CORRECT_PASSWORD)
                    access_granted <= 1'b1;
                else
                    access_granted <= 1'b0;
            end

            // Clock operation after successful authentication
            if (access_granted) begin

                if (seconds == 6'd59) begin
                    seconds <= 6'd0;

                    if (minutes == 6'd59) begin
                        minutes <= 6'd0;

                        if (hours == 5'd23)
                            hours <= 5'd0;
                        else
                            hours <= hours + 1'b1;
                    end
                    else begin
                        minutes <= minutes + 1'b1;
                    end
                end
                else begin
                    seconds <= seconds + 1'b1;
                end

            end
        end
    end

endmodule