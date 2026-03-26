; O jeito mais simples de exibir "Hello, World!" no emu8086

name "hi"           ; Define o nome do programa, neste caso, "hi".
                   
                   
org 100h            ; Inicia o codigo a partir do endereco 100h. 
                    ; Isso e necessario para programas COM, que comecam na posicao 100h.
                
                
                
jmp start           ; Pula a declaracao de dados e vai diretamente para o codigo de execucao.
                    ; Isso garante que o codigo inicie da posicao correta.
                
                
                
; Secao de dados:
msg:    db "Hello, World!", 0Dh, 0Ah, 24h  
                    ; Define a mensagem "Hello, World!" seguida por 0Dh (move cursor para inicio),
                    ; 0Ah (caractere de nova linha, após coloque na próxima linha cursor) e 24h (caractere especial que indica o fim da string para o DOS).
              
              
              
start:  
    ; Exibindo a mensagem
    mov dx, msg      ; Carrega o endereco da string 'msg' no registrador dx.
                     ; 'dx' vai conter o endereco de memoria onde a string comeca.

    mov ah, 09h      ; Carrega a funcao 09h do DOS no registrador ah.
                     ; Essa funcao exibe uma string na tela ate encontrar o caractere '$'.

    int 21h          ; Executa a interrupcao 21h do DOS, que usa a funcao 09h para exibir a string.
                     ; "Hello, World!" sera exibido na tela.
          
          
          
          
    ; Aguardando uma tecla ser pressionada
    mov ah, 0        ; Carrega a funcao 0 do BIOS no registrador ah.
                     ; Essa funcao espera por uma tecla pressionada.

    int 16h          ; Executa a interrupcao 16h do BIOS, que aguarda a entrada
