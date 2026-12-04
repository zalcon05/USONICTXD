module TRANSERIE (
    input wire CLK,
    input wire LD,
    input wire [7:0] DIN,
    output reg TXD,
    output wire RDY
);

    // Registro de desplazamiento de 10 bits
    reg [9:0] REG = 10'b1111111111;

    // Contador de transmision
    reg [5:0] C = 6'd50;

    // Proceso secuencial
    always @(posedge CLK or negedge LD) begin

        if (LD == 1'b0) begin
            REG <= {DIN, 2'b01};
            C   <= 6'd0;
        end
        else begin

            // Desplazamiento del registro
            REG <= {1'b1, REG[9:1]};

            // Transmision serial
            TXD <= REG[0];

            // Incremento del contador
            if (C < 6'd50) begin
                C <= C + 6'd1;
            end

        end
    end

    // Indicador de disponibilidad
    assign RDY = (C == 6'd12) ? 1'b1 : 1'b0;

endmodule
