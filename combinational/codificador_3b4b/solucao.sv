`timescale 1ns/10ps
// Tabela do slide. 011 e 111 caem ambos em 4'b1000.
module codificador_3b4b(
    input      [2:0] I,
    output reg [3:0] Q
);
always_comb
    case (I)
        3'b000: Q = 4'b0001;
        3'b001: Q = 4'b0010;
        3'b010: Q = 4'b0100;
        3'b011: Q = 4'b1000; // 011 e 111 caem no mesmo codigo
        3'b100: Q = 4'b1001;
        3'b101: Q = 4'b1010;
        3'b110: Q = 4'b1100;
        3'b111: Q = 4'b1000;
    endcase
endmodule
