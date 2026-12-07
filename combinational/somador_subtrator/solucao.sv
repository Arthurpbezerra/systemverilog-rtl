`timescale 1ns/10ps
// Slide: OP alto soma, OP baixo subtrai.
// O arquivo meu_somador_subtrator.sv do professor inverte os dois ramos do ternário.
module meu_somador_subtrator(
    input  [2:0] A,
    input  [2:0] B,
    input        OP,
    output [3:0] Q
);
assign Q = OP ? (A + B) : (A - B); // OP alto soma, como o slide
endmodule
