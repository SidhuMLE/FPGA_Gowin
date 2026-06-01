module top (
    input wire btn,
    output wire led
);
    assign led = ~btn;
endmodule