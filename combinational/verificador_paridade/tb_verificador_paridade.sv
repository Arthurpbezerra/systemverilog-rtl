`timescale 1ns/10ps
module tb;
reg        ENP, P, ENV;
reg  [7:0] A;
wire [8:0] Q;
wire       E;
integer erros;

verificador_paridade U1(.ENP(ENP), .A(A), .Q(Q), .P(P), .E(E), .ENV(ENV));

initial begin
    erros = 0;
    A = 8'b0000_0001; ENP = 1; ENV = 1;
    P = 1'b1; #10ns;
    if (Q !== 9'b1_0000_0001 || E !== 1'b0) erros = erros + 1;
    P = 1'b0; #10ns;                 // P diferente de ^A: erro
    if (E !== 1'b1) erros = erros + 1;
    ENV = 0; #10ns;                  // ENV baixo segura E em 0 mesmo com P errado
    if (E !== 1'b0) erros = erros + 1;
    ENP = 0; ENV = 1; #10ns;
    if (Q !== 9'd0) erros = erros + 1;
    if (erros == 0) $display("RESULTADO: OK");
    else            $display("RESULTADO: FALHOU %0d", erros);
    $finish;
end
endmodule
