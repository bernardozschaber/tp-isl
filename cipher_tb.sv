`timescale 1ns/1ps  //define a unidade de tempo (1ns) e a precisão (1ps) da simulação

module testbench;  //início do módulo de teste (testbench)

//entradas do módulo que será testado
    logic clk;                    //clock
    logic rst;                    //reset síncrono
    logic start;                  //start pra iniciar a cifra
    logic [7:0] key;              //chave de 8 bits
    logic [7:0] plaintext;        //texto claro de 8 bits

//saídas do DUT
    logic done;                   //avisa quando terminou
    logic [7:0] ciphertext;       //texto cifrado de 8 bits

//instancia o módulo que queremos testar
    xor_cipher uut (              
        .clk(clk),                
        .rst(rst),                
        .start(start),            
        .key(key),                
        .plaintext(plaintext),    
        .done(done),              
        .ciphertext(ciphertext)   
    );

//gera o clock de 10ns (100MHz) alternando o sinal a cada 5ns
    always #5 clk = ~clk;

//bloco inicial com os testes
    initial begin
      	$dumpfile("xor_cipher.vcd");    // nome do arquivo de saída VCD
		$dumpvars(0, testbench);        // grava todos os sinais do testbench

        $display("Início da simulação");  //avisa que começou

        //zera tudo antes de começar
        clk = 0;                     
        rst = 1;                     
        start = 0;                   
        key = 8'b0;                  
        plaintext = 8'b0;            

        #10 rst = 0;                 //tira o reset depois de um tempo

//teste 1
        plaintext = 8'b10101010;      
        key = 8'b11001100;            
        start = 1;                    
        #10 start = 0;                
        wait (done == 1);             
        #10;                          
		$display("_____________________________");
        $display("Teste 1:");         
        $display("Plaintext:  %b", plaintext);   
        $display("Key:        %b", key);         
        $display("Ciphertext: %b", ciphertext);  

//reset
        rst = 1; #10 rst = 0;         

//teste 2
        plaintext = 8'b11110000;      
        key = 8'b00001111;            
        start = 1;
        #10 start = 0;
        wait (done == 1);
        #10;
		$display("_____________________________");
        $display("Teste 2:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);

//reset
        rst = 1; #10 rst = 0;

//teste 3
        plaintext = 8'b00000000;      
        key = 8'b11111111;            
        start = 1;
        #10 start = 0;
        wait (done == 1);
        #10;
		$display("_____________________________");
        $display("Teste 3:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);

//reset
        rst = 1; #10 rst = 0;

//teste 4
        plaintext = 8'b11111111;      
        key = 8'b11111111;            
        start = 1;
        #10 start = 0;
        wait (done == 1);
        #10;
		$display("_____________________________");
        $display("Teste 4:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);

//reset
        rst = 1; #10 rst = 0;

//teste 5
        plaintext = 8'b01010101;      
        key = 8'b10101010;            
        start = 1;
        #10 start = 0;
        wait (done == 1);
        #10;
		$display("_____________________________");
        $display("Teste 5:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);

//reset
        rst = 1; #10 rst = 0;

//teste 6
        plaintext = 8'b10000001;      
        key = 8'b10000001;            
        start = 1;
        #10 start = 0;
        wait (done == 1);
        #10;
		$display("_____________________________");
        $display("Teste 6:");
        $display("Plaintext:  %b", plaintext);
        $display("Key:        %b", key);
        $display("Ciphertext: %b", ciphertext);

//reset
        rst = 1; #10 rst = 0;

//teste 7
//plaintext com padrão alternado e chave diferente
        plaintext = 8'b10101010;      
        key = 8'b00110011;            
        start = 1;                    
        #10 start = 0;                
        wait (done == 1);             
        #10;     
		$display("_____________________________");                     
        $display("Teste 7:");         
        $display("Plaintext:  %b", plaintext);   
        $display("Key:        %b", key);         
        $display("Ciphertext: %b", ciphertext);  

//reset 
        rst = 1; #10 rst = 0;

//teste 8
//plaintext e chave completamente opostos
        plaintext = 8'b01100110;      
        key = 8'b10011001;            
        start = 1;                    
        #10 start = 0;                
        wait (done == 1);             
        #10;                          
		$display("_____________________________");        
		$display("Teste 8:");         
        $display("Plaintext:  %b", plaintext);   
        $display("Key:        %b", key);         
        $display("Ciphertext: %b", ciphertext);  

//reset
        rst = 1; #10 rst = 0;

//teste 9
//plaintext cheio de 1 e chave com bits alternados
        plaintext = 8'b11111111;      
        key = 8'b11001100;            
        start = 1;                    
        #10 start = 0;                
        wait (done == 1);             
        #10;  
		$display("_____________________________");                        
        $display("Teste 9:");         
        $display("Plaintext:  %b", plaintext);   
        $display("Key:        %b", key);         
        $display("Ciphertext: %b", ciphertext);  

//reset 
        rst = 1; #10 rst = 0;

//teste 10
//plaintext zerado e chave com padrão alternado
        plaintext = 8'b00000000;      
        key = 8'b10101010;            
        start = 1;                    
        #10 start = 0;                
        wait (done == 1);             
        #10;               
      	$display("_____________________________");           
        $display("Teste 10:");         
        $display("Plaintext:  %b", plaintext);   
        $display("Key:        %b", key);         
        $display("Ciphertext: %b", ciphertext);  
		$display("_____________________________");

//termina
        $display("Fim da simulação");  //avisa que terminou
        $finish;                        //para a simulação com $finish para abrir o pop-up EPWave
    end

endmodule
