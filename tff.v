module tff(
    input T,
    input Clk,
    output reg Q,
    output NotQ
    );
    
    initial begin
        Q <= 0;
    end
    
    always @(posedge Clk) begin
        if (T) begin
            Q <= ~Q;
        end
    end
    
    assign NotQ = ~Q;
    
endmodule
