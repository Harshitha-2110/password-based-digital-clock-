# password-based-digital-clock-
Password-Based Digital Clock

Description

A secure digital clock system implemented in Verilog that displays the current time only when the correct password is entered.

Features

- 24-hour digital clock
- Password authentication
- Clock starts after correct password verification
- Incorrect password keeps the clock locked
- Reset functionality
- Fully simulated using a Verilog testbench

Inputs

Signal| Description
"clk"| System clock
"reset"| Resets the clock and authentication
"password"| 4-bit password input
"enter"| Password confirmation signal

Outputs

Signal| Description
"hours"| Current hour
"minutes"| Current minute
"seconds"| Current second
"access_granted"| Indicates successful password authentication

Default Password

The default password used in this project is:

"4'b1010"

Working

1. The system starts in the locked state.
2. The user enters a 4-bit password.
3. When "enter" is asserted, the password is checked.
4. If the password is correct, "access_granted" becomes HIGH.
5. The digital clock then counts seconds, minutes, and hours.
6. An incorrect password keeps the clock locked.

Simulation

The testbench:

- Applies reset.
- Tests an incorrect password.
- Tests the correct password.
- Verifies clock operation after authentication.
- Displays hours, minutes, seconds, and authentication status.

Tools

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave (optional)

Author

Harshitha
