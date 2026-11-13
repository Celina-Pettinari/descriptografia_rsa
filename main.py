import numpy as np
import busca

quant = int(input("\n  Quantos primos quer encontrar? \n  "))

txt = "result.txt"

busca.init(txt, quant)

dados = np.loadtxt(txt)
print(f"\n  {dados} \n")
