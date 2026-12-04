`timescale 1ns/10ps
module tb;
reg  [2:0] I;
wire [3:0] Q;
reg  [3:0] esp;
integer erros;

codificador_3b4b U1(.I(I), .Q(Q));

initial begin
    erros = 0;
    I = 0; #1;
    repeat (8) begin
        case (I)
            3'b000: esp = 4'b0001;
            3'b001: esp = 4'b0010;
            3'b010: esp = 4'b0100;
            3'b011: esp = 4'b1000;
            3'b100: esp = 4'b1001;
            3'b101: esp = 4'b1010;
            3'b110: esp = 4'b1100;
            3'b111: esp = 4'b1000; // mesma saida de 011
        endcase
        #10ns;
        if (Q !== esp) begin
            $display("ERRO I=%b Q=%b esp=%b", I, Q, esp);
            erros = erros + 1;
        end
        I = I + 1;
    end
    if (erros == 0) $display("RESULTADO: OK");
    else            $display("RESULTADO: FALHOU %0d", erros);
    $finish;
end
endmodule
