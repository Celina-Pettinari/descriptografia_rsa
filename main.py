from Crypto.PublicKey import RSA
from cpp import busca
import functions as f
import numpy as np

sim = ["Sim", "Yes", "sim", "yes", "S", "s", "Y", "y", "1", ""]

col1, col2 = [], []
busca_txt = "result.txt"
quant = 1000


def in_out():
    primos = np.loadtxt(busca_txt, dtype=int)
    
    coluna1, coluna2 = np.meshgrid(primos, primos, indexing='ij')
    coluna1, coluna2 = coluna1.ravel(), coluna2.ravel()
    return coluna1, coluna2


loop = "sim"
while loop in sim:
    try:
        primos = np.loadtxt(busca_txt, dtype=int)
        col1, col2 = in_out()
            
    except FileNotFoundError:
        busca.init(busca_txt, quant)
        col1, col2 = in_out()
            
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
                col1, col2 = in_out()
            
            case 2: 
                print(f"\n  {col1} \n")
            
            case 3:
                resp2 = input("\n  Insira a chave publica: \n  ")
                key_public = RSA.import_key(resp2)
                num1, num2 = f.produto(col1, col2, key_public.n)
            
            case 4:
                loop = "nao"
