module top(
    input [3:0] sw,
    input btnC,
    output [5:0] led
    );
    
    dff d_flip_flop(
        .D(sw[0]),
        .Clk(btnC),
        .Q(led[0]),
        .NotQ(led[1])
    );
    
    jkff jk_flip_flop(
        .J(sw[1]),
        .K(sw[2]),
        .Clk(btnC),
        .Q(led[2]),
        .NotQ(led[3])
    );
    
    tff t_flip_flop(
        .T(sw[3]),
        .Clk(btnC),
        .Q(led[4]),
        .NotQ(led[5])
    );
endmodule