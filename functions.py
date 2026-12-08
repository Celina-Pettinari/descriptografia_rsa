def produto(mult1, mult2, product):
    t = len(mult1)
    
    for i in range(t**2):
        c = i % t
        l = i // t
        
        if mult1[c] * mult2[l] == product:
            return mult1[c], mult2[l]
    return None, None
