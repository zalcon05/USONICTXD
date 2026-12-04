module CTRSERIE (
    input wire CLK,
    input wire RST,
    input wire RDY,
    output reg LD,
    output reg [3:0] ADD
);

    // Codificacion de estados
    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    // Registros de estado
    reg [1:0] EDOPRE;
    reg [1:0] EDOSIG;

    // Contador de direcciones
    reg [3:0] ADDR;

    // Proceso secuencial
    // Reset asincrono activo en bajo
    always @(posedge CLK or negedge RST) begin

        if (!RST) begin
            EDOPRE <= S0;
            ADDR   <= 4'b0000;
        end
        else begin

            EDOPRE <= EDOSIG;

            // Incremento de la direccion
            if ((EDOPRE == S3) && (RDY == 1'b1)) begin
                ADDR <= ADDR + 4'd1;
            end

        end
    end

    // Logica combinacional de estados siguientes
    always @(*) begin

        case (EDOPRE)

            S0: begin
                EDOSIG = S1;
            end

            S1: begin
                EDOSIG = S2;
            end

            S2: begin
                EDOSIG = S3;
            end

            S3: begin
                if (RDY == 1'b0)
                    EDOSIG = S3;
                else
                    EDOSIG = S0;
            end

            default: begin
                EDOSIG = S0;
            end

        endcase
    end

    // Logica combinacional de salidas
    always @(*) begin

        case (EDOPRE)

            S0: begin
                LD = 1'b1;
                ADD = ADDR;
            end

            S1: begin
                LD = 1'b1;
                ADD = ADDR;
            end

            S2: begin
                LD = 1'b0;
                ADD = ADDR;
            end

            S3: begin
                LD = 1'b1;
                ADD = ADDR;
            end

            default: begin
                LD = 1'b1;
                ADD = ADDR;
            end

        endcase
    end

endmodule
