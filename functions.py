def produto(primos, product):
    for primo in primos:
        if primo**2 > product:
            break
        
        elif product % primo == 0:
            return primo, product//primo
    return None, None


def key_private(e, num1, num2):
    phi = (num1-1) * (num2-1)
    try:
        d = pow(e, -1, phi)
        return d, phi
    
    except ValueError:
        print("\n  ERROR: primos invalido para essa chave \n ")
        return None, None


def descriptografia(mensagem, d, n):
    return pow(mensagem, d, n)
