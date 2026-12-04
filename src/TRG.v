module TRG (
    input wire RST,
    input wire CLK,
    output wire TG
);

    // Contador de 0 a 4,999,999
    reg [22:0] C;

    // Senal auxiliar de disparo
    wire AUXTG;

    // Contador con reset asincrono activo en bajo
    always @(posedge CLK or negedge RST) begin

        if (!RST) begin
            C <= 23'd0;
        end
        else begin
            if (C < 23'd4999999) begin
                C <= C + 23'd1;
            end
            else begin
                C <= 23'd0;
            end
        end

    end

    // Generacion del pulso de disparo
    assign AUXTG = ((C < 23'd500) && (C >= 23'd1)) ? 1'b1 : 1'b0;

    // Salida del modulo
    assign TG = AUXTG;

endmodule
