module DIV9600 (
    input  wire CLK,
    input  wire RST,
    output wire CLK2
);

    reg [11:0] CUENTA;
    reg AUX;

    always @(posedge CLK or negedge RST) begin
        if (RST == 1'b0) begin
            CUENTA <= 12'd0;
            AUX    <= 1'b0;
        end
        else begin
            if (CUENTA < 12'd2603) begin
                CUENTA <= CUENTA + 1'b1;
            end
            else begin
                CUENTA <= 12'd0;
                AUX    <= ~AUX;
            end
        end
    end

    assign CLK2 = AUX;

endmodule
