import numpy as np

def produto(vetor):
    product = np.outer(vetor, vetor)
    product = product.ravel()
    return product


def matriz(mult1, mult2, product, saida1, saida2, saida3):
    t = len(product)
    
    for i in range(t):
        if product[i] not in saida3:
            saida1.append(mult1[i])
            saida2.append(mult2[i])
            saida3.append(product[i])
