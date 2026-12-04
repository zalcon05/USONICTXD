module ABINBCD (
    input wire clk,
    input wire rst,
    input wire [7:0] ent,
    output reg [3:0] dig0,
    output reg [3:0] dig1,
    output reg [3:0] dig2
);

    // Contador de iteraciones
    reg [3:0] contador;

    // Registro de desplazamiento de 17 bits
    reg [16:0] reg_bcd;

    // Senal de dato disponible
    wire rdy;

    // Indicador de conversion terminada
    assign rdy = (contador == 4'b1101) ? 1'b1 : 1'b0;

    // Proceso secuencial
    // Reset asincrono activo en bajo
    always @(posedge clk or negedge rst) begin

        if (!rst) begin
            contador <= 4'b0000;
        end
        else begin

            contador <= contador + 4'b0001;

            case (contador)

                // Carga del dato binario
                4'b0000: begin
                    reg_bcd[7:0]  <= ent;
                    reg_bcd[16:8] <= 9'b000000000;
                end

                // Correccion BCD 1
                4'b0001: begin
                    if (reg_bcd[8:5] > 4'd4)
                        reg_bcd[8:5] <= reg_bcd[8:5] + 4'd3;
                end

                // Desplazamiento 1
                4'b0010: begin
                    reg_bcd[16:1] <= reg_bcd[15:0];
                end

                // Correccion BCD 2
                4'b0011: begin
                    if (reg_bcd[8:5] > 4'd4)
                        reg_bcd[8:5] <= reg_bcd[8:5] + 4'd3;
                end

                // Desplazamiento 2
                4'b0100: begin
                    reg_bcd[16:1] <= reg_bcd[15:0];
                end

                // Correccion BCD 3
                4'b0101: begin
                    if (reg_bcd[8:5] > 4'd4)
                        reg_bcd[8:5] <= reg_bcd[8:5] + 4'd3;
                end

                // Desplazamiento 3
                4'b0110: begin
                    reg_bcd[16:1] <= reg_bcd[15:0];
                end

                // Correccion BCD 4
                4'b0111: begin
                    if (reg_bcd[8:5] > 4'd4)
                        reg_bcd[8:5] <= reg_bcd[8:5] + 4'd3;

                    if (reg_bcd[12:9] > 4'd4)
                        reg_bcd[12:9] <= reg_bcd[12:9] + 4'd3;
                end

                // Desplazamiento 4
                4'b1000: begin
                    reg_bcd[16:1] <= reg_bcd[15:0];
                end

                // Correccion BCD 5
                4'b1001: begin
                    if (reg_bcd[8:5] > 4'd4)
                        reg_bcd[8:5] <= reg_bcd[8:5] + 4'd3;

                    if (reg_bcd[12:9] > 4'd4)
                        reg_bcd[12:9] <= reg_bcd[12:9] + 4'd3;
                end

                // Desplazamiento 5
                4'b1010: begin
                    reg_bcd[16:1] <= reg_bcd[15:0];
                end

                // Estado 11: sin operaciones
                4'b1011: begin
                end

                // Demas estados: sin operaciones
                default: begin
                end

            endcase
        end
    end

    // Salidas BCD
    // Se conserva la condicion de actualizacion del VHDL
    always @(*) begin

        if (rdy) begin
            dig0 = reg_bcd[8:5];
            dig1 = reg_bcd[12:9];
            dig2 = reg_bcd[16:13];
        end

    end

endmodule
