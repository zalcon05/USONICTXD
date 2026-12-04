/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_example (
//`default_nettype none

//module tt_um_distanciav (
    input  wire [7:0] ui_in,    // Entradas dedicadas
    output wire [7:0] uo_out,   // Salidas dedicadas
    input  wire [7:0] uio_in,   // IOs: Ruta de entrada
    output wire [7:0] uio_out,  // IOs: Ruta de salida
    output wire [7:0] uio_oe,   // IOs: Habilitación (0=entrada, 1=salida)
    input  wire       ena,      // Siempre en 1 cuando el diseño tiene energía
    input  wire       clk,      // Reloj del sistema
    input  wire       rst_n     // Reset activo en bajo (¡Ojo con la polaridad!)
);

    // 1. Adaptación de Reset
    // Tiny Tapeout usa reset activo en bajo (rst_n). Si tus submódulos
    // usan reset activo en alto (RST), lo invertimos aquí:
    wire rst = ~rst_n;

    // 2. Mapeo de Entradas
    wire eco = ui_in[0];        // Conectamos ECO al pin ui_in[0]

    // 3. Señales internas
    wire [9:0] ultrasal;
    wire [3:0] bcddig0;
    wire [3:0] bcddig1;
    wire [3:0] bcddig2;
    wire       txd;
    wire       trg;

    // 4. Instancias de tus submódulos
    ULTRAS A1 (
        .CLK  (clk),
        .RST  (rst),
        .E    (eco),
        .TG   (trg),
        .DOUT (ultrasal)
    );

    ABINBCD A2 (
        .clk  (clk),
        .rst  (rst),
        .ent  (ultrasal[7:0]),
        .dig0 (bcddig0),
        .dig1 (bcddig1),
        .dig2 (bcddig2)
    );

    MGTSERIE A3 (
        .CLK  (clk),
        .RST  (rst),
        .dig0 (bcddig0),
        .dig1 (bcddig1),
        .dig2 (bcddig2),
        .TXD  (txd)
    );

    // 5. Mapeo de Salidas
    assign uo_out[0]   = txd;           // TXD en uo_out[0]
    assign uo_out[1]   = trg;           // TRG en uo_out[1]
    assign uo_out[7:2] = 6'b000000;     // Pines de salida sin usar a 0

    // 6. Pines Bidireccionales (UIO) sin usar
    // Deben ponerse a 0 para evitar errores de síntesis (undriven nets)
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;       // Todos configurados como entradas

    // Evitar advertencias (warnings) del sintetizador por señales no usadas
    wire _unused = &{ena, ui_in[7:1], uio_in, ultrasal[9:8], 1'b0};

endmodule

