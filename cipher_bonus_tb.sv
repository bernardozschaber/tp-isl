`timescale 1ns/1ps  // define a unidade de tempo (1ns) e a precisão (1ps) da simulação

module testbench;

// Declaração das entradas do módulo que vamos testar
    logic clk;                 // clock
    logic rst;                 // reset síncrono
    logic start;               // sinal para iniciar a cifra
    logic [7:0] key;           // chave de 8 bits
    logic [15:0] plaintext;    // texto claro de 16 bits (maior que a chave)

// Declaração das saídas do DUT (Design Under Test)
    logic done;                // sinal que avisa quando terminou
    logic [15:0] ciphertext;   // texto cifrado de 16 bits

// Instanciação do módulo xor_cipher com PLAINTEXT_SIZE = 16
    xor_cipher #(.PLAINTEXT_SIZE(16)) uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .key(key),
        .plaintext(plaintext),
        .done(done),
        .ciphertext(ciphertext)
    );

// Geração do clock: alterna o sinal clk a cada 5ns (frequência de 100MHz)
    always #5 clk = ~clk;

// Bloco inicial com os testes
    initial begin
        // Configura a geração do arquivo de formas de onda
        $dumpfile("xor_cipher.vcd");       // nome do arquivo VCD
        $dumpvars(0, testbench);           // grava todos os sinais do testbench

        $display("Início da simulação");   // mensagem para avisar que a simulação começou

        // Inicializa todos os sinais com zero ou estado inicial seguro
        clk = 0;
        rst = 1;
        start = 0;
        key = 8'b0;
        plaintext = 16'b0;

        #10 rst = 0;  // desativa o reset depois de um pequeno atraso

    // Teste 1: plaintext maior, key se repete
        plaintext = 16'b1010101010101010;
        key = 8'b11001100;
        start = 1; #10 start = 0;               // aciona o start e desliga depois
        wait (done == 1); #10;                 // espera o done ficar 1
        $display("_____________________________");
        $display("Teste 1:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;                  // reseta tudo para o próximo teste

    // Teste 2: plaintext e chave diferentes
        plaintext = 16'b1111000011110000;
        key = 8'b00001111;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 2:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 3: plaintext todo zerado, chave cheia de 1
        plaintext = 16'b0000000000000000;
        key = 8'b11111111;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 3:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 4: plaintext e chave todos 1
        plaintext = 16'b1111111111111111;
        key = 8'b11111111;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 4:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 5: padrões alternados em plaintext e chave
        plaintext = 16'b0101010101010101;
        key = 8'b10101010;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 5:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 6: bits nas pontas iguais
        plaintext = 16'b1000000110000001;
        key = 8'b10000001;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 6:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 7: plaintext misturado, chave diferente
        plaintext = 16'b1010101000110011;
        key = 8'b00110011;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 7:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 8: padrões opostos
        plaintext = 16'b0110011010011001;
        key = 8'b10011001;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 8:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 9: plaintext com muitos 1s, chave com padrão repetido
        plaintext = 16'b1111111111001100;
        key = 8'b11001100;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 9:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

    // Teste 10: plaintext zerado com chave alternada
        plaintext = 16'b0000000010101010;
        key = 8'b10101010;
        start = 1; #10 start = 0;
        wait (done == 1); #10;
        $display("_____________________________");
        $display("Teste 10:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);
        rst = 1; #10 rst = 0;

        $display("Fim da simulação");  // avisa que a simulação acabou
        $finish;                      // termina a simulação e abre o EPWave
    end

endmodule
