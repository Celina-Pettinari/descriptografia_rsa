## Estrutura
>* busca_primos - classe que implementa a busca por uma determinada quantidade de primos.
A busca ocorre passando de impar em impar e dividindo por todos os números até sua raiz
-----------------------------------------------
>* main.cpp - diz ao python como compilar, converte os parametros, cria a classe e abre o arquivo e o fecha <br>
>* setup.py - transforma os modulos em modulos python
-----------------------------------------------
>* main.py - código principal <br>
>* functions.py - função de procura pela multiplicação

## Busca Primos
### Método init:
* Chama o método leitura que abre o arquivo txt com os números primos. Se o arquivo existir, retorna o último número, se não retorna 0
* Se o retorno é 0, inicia o arquivo com 2 e 3
* A partir do próximo número impar, chama em looping o metodo teste para verificar se o numero é primo, passando de impar em ímpar até obter a quantidade pedida

### Método teste:
* Passa por todos os impares apartir de 2, testando se consegue dividir pelo canditado.
* Se teste passar da √canditado (teste * teste = canditado), assume o canditado como numero primo e o retorna

## Main.py
