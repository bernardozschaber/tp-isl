`timescale 1ns/1ps //define a unidade de tempo (1ns) e a precisão (1ps) para a simulação

module xor_cipher #(
    parameter PLAINTEXT_SIZE = 16  //agora o plaintext pode ter qualquer tamanho (default: 16 bits)
)(
    input logic clk,                             //entrada: clock
    input logic rst,                             //entrada: reset
    input logic start,                           //entrada: start
    input logic [7:0] key,                       //entrada: chave fixa de 8 bits
    input logic [PLAINTEXT_SIZE-1:0] plaintext,  //entrada: plaintext de tamanho variável
    output logic done,                           //saída: done
    output logic [PLAINTEXT_SIZE-1:0] ciphertext //saída: ciphertext
);

//definição dos estados
    localparam [1:0] IDLE    = 2'b00;
    localparam [1:0] LOAD    = 2'b01;
    localparam [1:0] PROCESS = 2'b10;
    localparam [1:0] DONE    = 2'b11;

//declaração de sinais
    logic [1:0] state, next_state;
    logic [7:0] key_reg;
    logic [PLAINTEXT_SIZE-1:0] plaintext_reg;
    logic [PLAINTEXT_SIZE-1:0] ciphertext_reg;
    logic [$clog2(PLAINTEXT_SIZE)-1:0] bit_index;  //calcula o número de bits necessário pro índice

//joga o resultado pra saída
    assign ciphertext = ciphertext_reg;

//transição de estado
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

//próximo estado
    always_comb begin
        case (state)
            IDLE:    
                next_state = (start) ? LOAD : IDLE;
            LOAD:    
                next_state = PROCESS;
            PROCESS: 
                next_state = (bit_index == PLAINTEXT_SIZE - 1) ? DONE : PROCESS;
            DONE:    
                next_state = IDLE;
            default: 
                next_state = IDLE;
        endcase
    end

//lógica principal
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            done <= 1'b0;
            ciphertext_reg <= '0;
            key_reg <= 8'b0;
            plaintext_reg <= '0;
            bit_index <= '0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    ciphertext_reg <= '0;
                    key_reg <= 8'b0;
                    plaintext_reg <= '0;
                    bit_index <= '0;
                end

                LOAD: begin
                    key_reg <= key;
                    plaintext_reg <= plaintext;
                    ciphertext_reg <= '0;
                    bit_index <= '0;
                    done <= 1'b0;
                end

                PROCESS: begin
                    //faz o XOR entre o bit atual do plaintext e o bit da key correspondente (mod 8)
                    ciphertext_reg[bit_index] <= plaintext_reg[bit_index] ^ key_reg[bit_index % 8];

                    //incrementa o índice até processar todos os bits do plaintext
                    if (bit_index < PLAINTEXT_SIZE - 1)
                        bit_index <= bit_index + 1;
                end

                DONE: begin
                    done <= 1'b1;
                end
            endcase
        end
    end

endmodule