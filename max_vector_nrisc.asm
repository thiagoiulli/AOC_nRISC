.text
inicio:
addi 15 #carrega pra $s1 o endereço do maior valor ate o momento do array
load $s3, $s1 #carrega pra $s3 o maior valor ate o momento
addi 14 #carrega pra $s1 o endereço de i
load $s2, $s1 #carrega pra $s1 o valor de i
load $s2, $s2 #carrega pra $s2 o valor do array[i]
slt $s2, $s3 #verifica se o array[i] é menor que o maior valor ate o momento
mov $s3, $s1 #salva o valor da comparaçao em $s3, pra liberar $s1
addi 11 #carrega o endereço de "pular" pra $s1
jumpr $s3, $s1 #caso $s3 seja 1 (maior > array[i]), pula pra $s1
addi 15 #carrega o endereço do maior valor
store $s2, $s1 #salva o array[i] no endereço do maior valor
pular:
addi 14 #carrega para $s1 o endereço de i
load $s2, $s1 #carrega o valor de i para $s2
addi 1 #carrega 1 para $s1
add $s1, $s2 #adiciona $s1 (1) com $s2 (i)
mov $s2, $s1 #salva o valor da soma em $s2
addi 14 #carrega o endereço de i (14) em $s1
store $s2, $s1 #salva o valor de $s2 (i+1) em $s1 (endereço de i)
addi 13 #carrega 13 (n-1 do array) para $s1
slt $s2, $s1 #verifica se o i é menor que n-1
jumpr $s1, $s0 #se o i < n-1 $s1 vai ser 1, logo vai pular para 0 (inicio)
halt


.data
vetor: .word 2, 3, 4, 5, 6, 3, 9, 12, 3, 1, 23, 0, 8, 1
i: .word 0
maior: .word 0
