.text
lw $t3, 60($zero) #carrega o maior valor
inicio:
lw $t2, 56($zero) #carrega i pra t2
lw $t2, 0 ($t2) #carrega pra t2 o indice i do array
slt $t1, $t3, $t2
bne $t1, 1, pular
#t2 maior q t3 (maior valor
add $t3, $zero, $t2
sw $t3, 60($zero) #acho q nao precisa ficar salvando
pular:
lw $t2, 56($zero)
addi $t2, $t2, 4 #aumentando i e salvando
sw $t2, 56($zero)
beq $t2, 52, fim #verifica para sair do loop
j inicio #loop
fim:
sw $t3, 60($zero) #salva o maior valor

.data
vetor: .word 2, 3, 4, 5, 6, 7, 7, 3, 23, 4, 7, 2, 0, 8
i: .word 0
maior: .word 0

#nao fiz de maneira otimizada, ja fiz pensando no meu projeto e da forma mais facil para passar pro meu assembly
