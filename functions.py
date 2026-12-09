def produto(primos, product):
    for primo in primos:
        if primo**2 >= product:
            break
        
        elif product % primo == 0:
            return primo, product//primo
    return None, None
