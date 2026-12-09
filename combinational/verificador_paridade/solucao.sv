`timescale 1ns/10ps
// Codifica paridade par em Q[8] e acusa erro se P não bater com ^A.
// ENV baixo segura E em 0. ENP baixo segura Q em 0.
module verificador_paridade(
    input        ENP,
    input  [7:0] A,
    output [8:0] Q,
    input        P,
    output       E,
    input        ENV
);
assign Q = ENP ? {^A, A} : 9'd0;                  // ENP baixo segura Q em 0
assign E = (ENV && (P != (^A))) ? 1'b1 : 1'b0;     // ENV baixo segura E em 0
endmodule
