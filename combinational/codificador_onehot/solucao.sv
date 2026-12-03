`timescale 1ns/10ps
// Binário A[1:0] -> one-hot X[3:0], tabela do slide.
module codificador_onehot(
    input      [1:0] A,
    output reg [3:0] X
);
always_comb
    case (A)
        2'b00: X = 4'b0001; // a posicao do unico 1 e o valor de A
        2'b01: X = 4'b0010;
        2'b10: X = 4'b0100;
        2'b11: X = 4'b1000;
    endcase
endmodule
