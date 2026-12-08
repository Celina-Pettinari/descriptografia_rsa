#ifndef BUSCA_PRIMOS_H
#define BUSCA_PRIMOS_H
    #include <fstream>
    #include <gmpxx.h>
    #include <string>
    
    #define ios std::ios
    class busca
    {
        protected:
            std::fstream txt;
            
	    mpz_class leitura();
	    int teste(mpz_class test = 1);
	
	public:
	    busca(std::string nome);
	    void init(int loop);
	    void close();
    };
#endif
