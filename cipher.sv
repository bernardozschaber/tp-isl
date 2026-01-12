`timescale 1ns/1ps  //define a unidade de tempo (1ns) e a precisão (1ps) para a simulação

module xor_cipher (  //início do módulo chamado xor_cipher
    input logic clk,               //entrada: sinal de clock
    input logic rst,               //entrada: sinal de reset síncrono (ativa em nível alto)
    input logic start,             //entrada: sinal para iniciar a operação de cifra
    input logic [7:0] key,         //entrada: chave de 8 bits
    input logic [7:0] plaintext,   //entrada: texto claro de 8 bits
    output logic done,             //saída: sinal que indica a conclusão da cifra
    output logic [7:0] ciphertext  //saída: resultado da cifra (texto cifrado)
);

//definicao de estados
//estados representados por números binários de 2 bits
    localparam [1:0] IDLE    = 2'b00;  //esperando
    localparam [1:0] LOAD    = 2'b01;  //carregando dados
    localparam [1:0] PROCESS = 2'b10;  //processando a cifra
    localparam [1:0] DONE    = 2'b11;  //finalizou

//declaracao de sinais
    logic [1:0] state, next_state;        //estado atual e próximo estado

    logic [7:0] key_reg;                  //registrador pra guardar a chave
    logic [7:0] plaintext_reg;            //registrador pra guardar o texto claro
    logic [7:0] ciphertext_reg;           //registrador pra guardar o resultado
    logic [2:0] bit_index;                //índice do bit atual (0 a 7)

//joga o valor do registrador de saída na saída do módulo
    assign ciphertext = ciphertext_reg;

//logica de transicao de estados
//atualiza o estado na borda do clock ou no reset
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;        //se reset, volta pro estado inicial
        end else begin
            state <= next_state;  //senão, segue pro próximo estado
        end
    end

//logica do proximo estado
//decide qual será o próximo estado baseado no atual e nos sinais de controle
    always_comb begin
        case (state)
            IDLE:    
                next_state = (start) ? LOAD : IDLE;                   //se start for 1, vai pra LOAD, senão fica no IDLE
            LOAD:    
                next_state = PROCESS;                                  //sempre sai do LOAD pro PROCESS
            PROCESS: 
                next_state = (bit_index == 3'd7) ? DONE : PROCESS;     //se chegou no último bit, vai pro DONE
            DONE:    
                next_state = IDLE;                                     //depois de concluir, volta pra IDLE
            default: 
                next_state = IDLE;                                     //por segurança, se der ruim, volta pro IDLE
        endcase
    end

//logica sequencial principal
//aqui é onde as coisas realmente acontecem: ações pra cada estado
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            done <= 1'b0;                   //desliga o done
            ciphertext_reg <= 8'b0;         //zera o resultado
            key_reg <= 8'b0;                //zera a chave
            plaintext_reg <= 8'b0;          //zera o texto claro
            bit_index <= 3'b0;              //zera o contador de bits
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;           //mantém done desligado
                    ciphertext_reg <= 8'b0; //zera o resultado
                    key_reg <= 8'b0;        //zera a chave
                    plaintext_reg <= 8'b0;  //zera o texto claro
                    bit_index <= 3'b0;      //zera o índice
                end

                LOAD: begin
                    key_reg <= key;                     //carrega a chave pra dentro do registrador
                    plaintext_reg <= plaintext;         //carrega o texto claro também
                    ciphertext_reg <= 8'b0;             //zera o resultado pra começar do zero
                    bit_index <= 3'b0;                  //começa do primeiro bit
                    done <= 1'b0;                       //garante que o done ainda tá desligado
                end

                PROCESS: begin
                    //faz o XOR do bit atual e salva no registrador do resultado
                    ciphertext_reg[bit_index] <= plaintext_reg[bit_index] ^ key_reg[bit_index];

                    //se ainda não chegou no último bit, incrementa o índice
                    if (bit_index < 3'd7)
                        bit_index <= bit_index + 3'd1;
                end

                DONE: begin
                    done <= 1'b1;      //liga o done pra avisar que terminou
                end
            endcase
        end
    end

endmodule  //fim do módulo xor_cipher
