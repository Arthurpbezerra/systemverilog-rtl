`timescale 1ns/10ps
module tb;
reg  [2:0] A, B;
reg        OP;
wire [3:0] Q;
integer erros;

meu_somador_subtrator inst(A, B, OP, Q);

initial begin
    erros = 0;
    OP = 1; A = 3; B = 1; #10ns; // OP alto soma
    if (Q !== 4'd4) erros = erros + 1;
    OP = 0; A = 3; B = 1; #10ns;
    if (Q !== 4'd2) erros = erros + 1;
    OP = 0; A = 1; B = 2; #10ns;
    if (Q !== 4'b1111) erros = erros + 1; // 1 - 2 em 4 bits: -1 e 1111
    OP = 1; A = 7; B = 1; #10ns;
    if (Q !== 4'd8) erros = erros + 1;
    if (erros == 0) $display("RESULTADO: OK");
    else            $display("RESULTADO: FALHOU %0d", erros);
    $finish;
end
endmodule
