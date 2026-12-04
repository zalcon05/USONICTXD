module ECO (
    input wire CLK,
    input wire RST,
    input wire E,
    output wire [9:0] DOUT
);

    // Codificacion de estados
    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    // Registros de estado
    reg [1:0] EDOPRE;
    reg [1:0] EDOSIG;

    // Contadores
    reg [11:0] C0;
    reg [9:0] C1;

    // Registro auxiliar
    reg [9:0] AUX;

    // Proceso secuencial: estados y contadores
    // Reset asincrono activo en bajo
    always @(posedge CLK or negedge RST) begin

        if (!RST) begin
            EDOPRE <= S0;
            C0     <= 12'd0;
            C1     <= 10'd0;
        end
        else begin

            EDOPRE <= EDOSIG;

            if (EDOPRE == S1) begin

                if (C0 < 12'd2899) begin
                    C0 <= C0 + 12'd1;
                end
                else begin
                    C0 <= 12'd0;
                    C1 <= C1 + 10'd1;
                end

            end
            else if (EDOPRE == S3) begin
                C1 <= 10'd0;
            end

        end
    end

    // Logica combinacional de la maquina de estados
    always @(*) begin

        case (EDOPRE)

            S0: begin
                if (E == 1'b0)
                    EDOSIG = S0;
                else
                    EDOSIG = S1;
            end

            S1: begin
                if (E == 1'b1)
                    EDOSIG = S1;
                else
                    EDOSIG = S2;
            end

            S2: begin
                EDOSIG = S3;
            end

            S3: begin
                EDOSIG = S0;
            end

            default: begin
                EDOSIG = S0;
            end

        endcase
    end

    // Registro auxiliar para almacenar la medicion
    // Se conserva el comportamiento del codigo VHDL original
    always @(*) begin
        if (EDOPRE == S2)
            AUX = C1;
    end

    // Asignacion de salida
    assign DOUT = AUX;

endmodule
