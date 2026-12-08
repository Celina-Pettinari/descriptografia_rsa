#include "busca_primos.h"

#include <gmpxx.h>
#include <gmpxx.h>
#include <string>


#define ios std::ios

int busca::teste(mpz_class test)
    {
         for (mpz_class div = 3; div*div <= test; div+=2)
	     if (test % div == 0)
	         return 0;
         
         return 1;
    }
        
mpz_class busca::leitura()
    {
        mpz_class linha, num;
	
	if (txt.is_open())
	{
	    while ((txt >> linha) && linha != EOF)
	        num = linha;
                
	    txt.clear();
	    return num;
	}
	
	else
	    { txt.close(); return 1; }
    }
        
busca::busca(std::string nome) { txt.open(nome, ios::in | ios::out |
		                 ios::app); }

void busca::init(int loop)
{
    mpz_class test = leitura();
    
    if (!test)
    { 
        txt << ++test << '\n';
	txt << ++test << '\n';
	txt << ++test << '\n';
    }
	     
    test += 2;
    
    for (int i = 0; i < loop; test += 2)
        if (teste(test))
	    { txt << test << '\n'; i++; }
}

void busca::close() { txt.close(); }
