module MGTSERIE (
    input wire CLK,
    input wire RST,
    input wire [3:0] dig0,
    input wire [3:0] dig1,
    input wire [3:0] dig2,
    output wire TXD
);

    // Senales internas
    wire N1;
    wire N2;
    wire N3;

    wire [3:0] N5;
    wire [7:0] N4;
    reg  [7:0] N4A;

    // Instancia del controlador serial
    CTRSERIE A1 (
        .CLK (CLK),
        .RST (RST),
        .RDY (N1),
        .LD  (N2),
        .ADD (N5)
    );

    // Instancia de la memoria ROM
    MEMROM A2 (
        .ADD  (N5),
        .DOUT (N4)
    );

    // Instancia del transmisor UART
    TS9600 A3 (
        .CLK50MZ (CLK),
        .LD      (N2),
        .DIN     (N4A),
        .RDY     (N1),
        .TXD     (TXD)
    );

    // Seleccion de datos para transmision
    always @(*) begin

        case (N5)

            // Transmision de centenas
            4'b1011: N4A = {4'b0011, dig2};

            // Transmision de decenas
            4'b1100: N4A = {4'b0011, dig1};

            // Transmision de unidades
            4'b1101: N4A = {4'b0011, dig0};

            // Otros caracteres desde la ROM
            default: N4A = N4;

        endcase

    end

endmodule
