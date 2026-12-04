module TS9600 (
    input wire CLK50MZ,
    input wire LD,
    input wire [7:0] DIN,
    output wire RDY,
    output wire TXD
);

    // Senal de reloj auxiliar
    wire AUXCLK;

    // Instancia del transmisor serial
    TRANSERIE A1 (
        .CLK (AUXCLK),
        .LD  (LD),
        .DIN (DIN),
        .TXD (TXD),
        .RDY (RDY)
    );

    // Instancia del divisor de frecuencia
    DIV9600 A2 (
        .CLK  (CLK50MZ),
        .RST  (LD),
        .CLK2 (AUXCLK)
    );

endmodule
