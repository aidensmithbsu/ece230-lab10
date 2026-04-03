module jkff(
    input J,
    input K,
    input Clk,
    output reg Q,
    output NotQ
    );
    
    initial begin
        Q <= 0;
    end
    
    always @(posedge Clk) begin
        if (J && K) begin
            Q <= ~Q;
        end else if(~J && K) begin
            Q <= 0;
        end else if (J && ~K) begin
            Q <= 1;
        end
    end
    
    assign NotQ = ~Q;
    
endmodule