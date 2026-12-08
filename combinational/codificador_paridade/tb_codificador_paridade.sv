`timescale 1ns/10ps
module tb;
reg        EN;
reg  [7:0] A;
wire [8:0] Q;
integer erros;

codificador_paridade U1(.EN(EN), .A(A), .Q(Q));

initial begin
    erros = 0;
    EN = 1; A = 8'b0000_0001; #10ns; // um bit 1: paridade par vale 1, em Q[8]
    if (Q !== 9'b1_0000_0001) erros = erros + 1;
    A = 8'b0000_0011; #10ns;
    if (Q !== 9'b0_0000_0011) erros = erros + 1;
    A = 8'b1111_1111; #10ns;
    if (Q !== 9'b0_1111_1111) erros = erros + 1;
    EN = 0; #10ns;                   // EN baixo zera a saida inteira
    if (Q !== 9'd0) erros = erros + 1;
    if (erros == 0) $display("RESULTADO: OK");
    else            $display("RESULTADO: FALHOU %0d", erros);
    $finish;
end
endmodule
