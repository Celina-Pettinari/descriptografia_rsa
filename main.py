from Crypto.PublicKey import RSA
from cpp import busca
import functions as f

sim = ["Sim", "Yes", "sim", "yes", "S", "s", "Y", "y", "1", ""]
sair = ["Sair", "Cancelar", "Cancel", "Exit", "sair", "exit", "cancelar", "cancel"]

busca_txt = "result.txt"
quant = 1000
primos = []


def leitura():
    with open(busca_txt, "r", encoding="utf-8") as file:
        return [int(line.strip()) for line in file if line.strip()]


loop = "sim"
while loop in sim:
    try:
        primos = leitura()
            
    except FileNotFoundError:
        busca.init(busca_txt, quant)
        primos = leitura()
    
    while True:
        try:
            print("\n\n  -_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_")
            resp = int(input("  * O que quer fazer?" +
                        "\n  1 - Encontrar novos números primos" +
                        "\n  2 - Ver primos encontrados" +
                        "\n  3 - Descobrir RSA \n  "
                        "\n  4 - sair \n  "))
            
            match resp:
                case 1:
                    while True:
                        try:
                            quant = int(input("\n  Quantos primos quer encontrar? \n  " +
                                             "* digite 0 para voltar * \n  "))
                            break
                        except ValueError:
                            pass

                    if quant:
                        busca.init(busca_txt, quant)
                        primos = leitura()
                
                case 2: 
                    print(f"\n  {primos} \n")
                
                case 3:
                    while True:
                        caminho = input("\n  Caminho do arquivo com a chave pública: \n  " +
                                       "* digite sair para voltar * \n  ").strip()
                        if caminho in sair:
                            break
                        
                        try:
                            with open(caminho, "rb") as file:
                                dados = file.read()
                                key_public = RSA.import_key(dados)

                            num1, num2 = f.produto(primos, key_public.n)
                            break
                        
                        except ValueError:
                            print("\n  ERROR: chave publica invalida \n ")
                        except FileNotFoundError:
                            print("\n  ERROR: arquivo nao encontrado \n ")

                    if caminho in sair:
                        break
                    
                    if num1:
                        d, phi = f.key_private(key_public.e, num1, num2)
                        if d != None:
                            print(f"\n  d (expoente privado): {d} \t phi (totiente de Euler): {phi}")
                            
                            resp2 = input("\n  Descriptografar mensagem? \n  ")
                            if resp2 in sim:
                                while True:
                                    try:
                                        bits = int(input("\n  Mensagem em binario: \n  " +
                                                        "* digite 0 para voltar * \n  "), 2)
                                        if bits == 0:
                                            break
                                        
                                        mensagem = f.descriptografia(bits, d, key_public.n)
                                        print(f"\n  Mensagem: \n  {f.converte(mensagem)}")
                                        break
                                    except ValueError:
                                        print("\n  ERROR: codigo invalido \n ")
                        else:
                            print("\n  ERROR: primos invalido para essa chave \n ")
                    else:
                        print("\n  ERROR: primos faltando na lista \n ")
                
                case 4:
                    loop = "nao"
            break
        except ValueError:
            pass
