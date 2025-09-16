module tb_accumulator();
    logic clk;
    logic reset;
    logic Load;
    logic Enable;
    logic[7:0] reg_in;
    logic[7:0] reg_out;

    logic[7:0] expected_value [];

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        expected_value = new[2];
        expected_value[0] = 8'hff;
        expected_value[1] = 8'h00;
        Load = 1'b1;
        Enable = 1'b1;
        reset = 1'b0;
        #10
        reset = 1'b1;
    end

    accumulator  a1(
    .clk(clk),
    .clr(reset),
    .Load(Load),
    .Enable(Enable),
    .reg_in(reg_in),
    .reg_out(reg_out)  );

    initial begin
        // Load value into accumulator
        reg_in = expected_value[0];
        Load = 1'b0;
        #10
        Enable = 1'b0;
        if (reg_out === expected_value[0]) begin
            $error("Error");
        end
        
    end

endmodule