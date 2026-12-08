`timescale 1ns/10ps
// Paridade par no bit mais significativo de Q. EN baixo zera a saída.
module codificador_paridade(
    input        EN,
    input  [7:0] A,
    output [8:0] Q
);
assign Q = EN ? {^A, A} : 9'd0; // ^A fica em Q[8]; EN baixo zera tudo
endmodule
