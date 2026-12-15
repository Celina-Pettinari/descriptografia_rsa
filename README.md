## Estrutura
-----------------------------------------------
>* busca_primos - classe que implementa a busca por uma determinada quantidade de primos.
A busca ocorre passando de impar em impar e dividindo por todos os números até sua raiz
-----------------------------------------------
>* main.cpp - diz ao python como compilar, converte os parametros, cria a classe e abre o arquivo e o fecha <br>
>* setup.py - transforma os modulos em modulos python
-----------------------------------------------
>* main.py - código principal <br>
>* functions.py - função de procura pela multiplicação
-----------------------------------------------

## Busca Primos
### Método init:
* Chama o método leitura que abre o arquivo txt com os números primos. Se o arquivo existir, retorna o último número, se não retorna 0
* Se o retorno é 0, inicia o arquivo com 2 e 3
* A partir do próximo número impar, chama em looping o metodo teste para verificar se o numero é primo, passando de impar em ímpar até obter a quantidade pedida

### Método teste:
* Passa por todos os impares apartir de 2, testando se consegue dividir pelo canditado.
* Se teste passar da √canditado (teste * teste = canditado), assume o canditado como numero primo e o retorna

## Main.py
Funciona através de um menu de opções e todos os tratamentos de erros ocorrem por um while true, com possibilidade de cancelamento sem finalizar o programa.
Se o arquivo de comunicação entre o python e c++ não existir, chama o módulo busca_primos com o padrão de mil primos + o 2 e o 3 e salva em um vetor de inteiros.

### 1 - Encontrar novos primos:
Ativa o módulo em c++ do busca_primos.cpp passando o nome do arquivo de saida e a quantidade desejada de números. Em seguida faz a leitura do arquivo salvando em uma variavel.

### 2 - Ver primos encontrados:
Imprime a variável criada com os numeros do arquivo.

### 3 - Descobrir RSA:
pede a chave publica do RSA e obtem o N da chave pela biblioteca PyCryptodome e chama a função produto do módulo functions.py:
-----------------------------------------------
> produto - calcula o dois multiplos dividindo todos os primos do arquivo por N, ou até ultrapassar a raiz de N (√n).
-----------------------------------------------
após o retorno chama a função key_private do mesmo módulo:
-----------------------------------------------
> key private: recebe os dois multiplos e calcula phi por (num1 - 1) * (num2 - 1), depois calcula o modulo inverso por meio da função pow(e, -1, phi), onde o E obtem pela biblioteca, e retorna d e phi
-----------------------------------------------
após exibe a chave privada encontrada e pergunta se deseja descriptografar uma mensagem criptografada em binario. Em caso afirmativo chama as funções:
-----------------------------------------------
> * descriptografia - usa pow(mensagem, d, n) para descriptografar.
> * converte - converte em um texto legivel e o retorna
-----------------------------------------------

### 4 - Sair:
fecha o programa. 