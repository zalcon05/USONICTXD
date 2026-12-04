
module ULTRAS (
    input wire CLK,
    input wire RST,
    input wire E,
    output wire TG,
    output wire [9:0] DOUT
);

    // Instancia del módulo ECO
    ECO A1 (
        .CLK  (CLK),
        .RST  (RST),
        .E    (E),
        .DOUT (DOUT)
    );

    // Instancia del módulo TRG
    TRG A2 (
        .RST (RST),
        .CLK (CLK),
        .TG  (TG)
    );

endmodule
