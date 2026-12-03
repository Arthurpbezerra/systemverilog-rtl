`timescale 1ns/10ps
module tb;
reg  [1:0] A;
wire [3:0] X;
integer erros;

codificador_onehot U1(.A(A), .X(X));

initial begin
    erros = 0;
    A = 2'b00; #10ns; if (X !== 4'b0001) erros = erros + 1; // um unico 1, na posicao do valor
    A = 2'b01; #10ns; if (X !== 4'b0010) erros = erros + 1;
    A = 2'b10; #10ns; if (X !== 4'b0100) erros = erros + 1;
    A = 2'b11; #10ns; if (X !== 4'b1000) erros = erros + 1;
    if (erros == 0) $display("RESULTADO: OK");
    else            $display("RESULTADO: FALHOU %0d", erros);
    $finish;
end
endmodule
