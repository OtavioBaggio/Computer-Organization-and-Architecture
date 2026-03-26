add a1, num2    ;Soma o valor de 'num2'(3) ao valor que ja esta em 'al' (5).
                ;Agora 'al'  contem o resultado da soma (8).


mov resultado, al   ;Armazena o valor de 'al' (8) na variavel 'resultado'.


;Exibindo a string "Resultado: "
mov ah, 09h     ;Carrega o codigo da funcao de interrupcao 09h do DOS em 'ah'.
                ;Essa funcao exibe uma string na tela.

lea dx, msg     ;Carrega o endereco da string 'msg' no registrador 'dx'.
                ;O comando 'lea' (Load Effective Address) pega o endereço da variavel.
     
int 21h 




;Exibindo o numero do resultado
mov ah, 02h


mov dl, resultado



add dl, 30h


int 21h



;Finalizando o programa
mov ah, 4Ch
int 21h

i start     ;Indica o final do programa e define o ponto de entrada(start).