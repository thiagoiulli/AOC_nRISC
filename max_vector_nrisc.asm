.text
inicio:
addi 15 #carrega pra $1 o endereço do maior valor ate o momento do array
load $3, $1 #carrega pra $3 o maior valor ate o momento
addi 14 #carrega pra $1 o endereço de i
load $2, $1 #carrega pra $1 o valor de i
load $2, $2 #carrega pra $2 o valor do array[i]
slt $2, $3 #verifica se o array[i] é menor que o maior valor ate o momento
mov $3, $1 #salva o valor da comparaçao em $3, pra liberar $1
addi 11 #carrega o endereço de "pular" pra $1
jumpr $3, $1 #caso $3 seja 1 (maior > array[i]), pula pra $1
addi 15 #carrega o endereço do maior valor
store $2, $1 #salva o array[i] no endereço do maior valor
pular:
addi 14 #carrega para $1 o endereço de i
load $2, $1 #carrega o valor de i para $2
addi 1 #carrega 1 para $1
add $1, $2 #adiciona $1 (1) com $2 (i)
mov $2, $1 #salva o valor da soma em $2
addi 14 #carrega o endereço de i (14) em $1
store $2, $1 #salva o valor de $2 (i+1) em $1 (endereço de i)
addi 13 #carrega 13 (n-1 do array) para $1
slt $2, $1 #verifica se o i é menor que n-1
jumpr $1, $0 #se o i < n-1 $1 vai ser 1, logo vai pular para 0 (inicio)
halt


.data
vetor: .word 2, 3, 4, 5, 6, 3, 9, 12, 3, 1, 23, 0, 8, 1
i: .word 0
maior: .word 0
