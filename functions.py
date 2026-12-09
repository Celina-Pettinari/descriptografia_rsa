def produto(primos, product):
    for primo in primos:
        if product % primo == 0:
            return primo, product//primo
        
        elif primo >= product:
            break
    return None, None
