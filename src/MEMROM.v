module MEMROM (
    input wire [3:0] ADD,
    output wire [7:0] DOUT
);

    // Memoria ROM de 16 posiciones de 8 bits
    reg [7:0] MEMORIA [0:15];

    // Inicializacion de la memoria
    initial begin

        MEMORIA[0]  = 8'b01000100;
        MEMORIA[1]  = 8'b01101001;
        MEMORIA[2]  = 8'b01110011;
        MEMORIA[3]  = 8'b01110100;
        MEMORIA[4]  = 8'b01100001;
        MEMORIA[5]  = 8'b01101110;
        MEMORIA[6]  = 8'b01100011;
        MEMORIA[7]  = 8'b01101001;
        MEMORIA[8]  = 8'b01100001;
        MEMORIA[9]  = 8'b00111010;
        MEMORIA[10] = 8'b00100000;
        MEMORIA[11] = 8'b01011000;
        MEMORIA[12] = 8'b01011000;
        MEMORIA[13] = 8'b01011000;
        MEMORIA[14] = 8'b00001010;
        MEMORIA[15] = 8'b00001101;

    end

    // Lectura combinacional de la memoria
    assign DOUT = MEMORIA[ADD];

endmodule
