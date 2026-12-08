from Crypto.PublicKey import RSA
from cpp import busca
import functions as f
import numpy as np

sim = ["Sim", "Yes", "sim", "yes", "S", "s", "Y", "y", "1", ""]

col1, col2, product = [], [], []
quant = 1000


def in_out(col1, col2, product):
    busca_txt = "result.txt"
    
    primos = np.loadtxt(busca_txt, dtype=int)
    c1, c2 = np.meshgrid(primos, primos, indexing='ij')
    c1, c2 = c1.ravel(), c2.ravel()
    
    f.matriz(c1, c2, f.produto(primos), col1, col2, product)


loop = "sim"
while loop in sim:
    try:
        primos = np.loadtxt(busca_txt, dtype=int)
        in_out(col1, col2, product)
            
    except FileNotFoundError:
        busca.init(busca_txt, quant)
        in_out(col1, col2, product)
            
    else:
        print("\n\n  -_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_")
        resp = int(input("  O que quer fazer?" +
                           "\n  1 - Encontrar novos números primos" +
                           "\n  2 - Ver primos encontrados" +
                           "\n  3 - Quebrar RSA \n  "
                           "\n  4 - sair \n  "))
        
        match resp:
            case 1:
                quant = int(input("\n  Quantos primos quer encontrar? \n  "))
                busca.init(busca_txt, quant)
                in_out(col1, col2, product)
            
            case 2: 
                print(f"\n  {col1} \n")
            
            case 3:
                resp2 = input("\n  Insira a chave publica: \n  ")
                key_public = RSA.import_key(resp2)
            
            case 4:
                loop = "nao"
                
