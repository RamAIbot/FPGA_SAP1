module accumulator (
    clk,
    clr,
    Load,
    Enable,
    reg_in,
    reg_out
);
    // Clock and Reset signals
    input bit clk; // Clock.
    input bit clr; // [active low] Clears the Register data.

    //Control Signals
    input bit Load; // [active low] Loads the data from the bus to the Registers.
    input bit Enable; // [active low] Sends the Register data to the bus.

    //Storage element
    reg[7:0] ACC_REGISTER;

    //Input and output
    input tri[7:0] reg_in; // 8 bit tristate input from the bus.
    output tri[7:0] reg_out; // 8 bit tristate output to the bus.

    //Intermediate wires
    // bit[7:0] reg_out_temp;

    always @(posedge clk) begin
        if(clr == 1'b0) begin
            // reg_out_temp <= 8'b00000000;
            ACC_REGISTER <= 8'b00000000;
        end
        else if(Load == 1'b0) begin
            ACC_REGISTER <= reg_in;
        end
    end

    assign reg_out = (Enable == 1'b0) ? ACC_REGISTER : 8'bzzzzzzzz;

endmodule