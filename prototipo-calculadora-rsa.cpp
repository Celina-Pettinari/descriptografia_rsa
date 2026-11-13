#include <iostream>
using namespace std;

//algoritmo de euclides pra achar o expoente da chave publica pra depois achar o da privada
int Euclid(int a, int b) {
    
    while(b != 0) {
        
        int resto = a % b;
        a = b;
        b = resto;
        
        if(resto == 1) {
            
            return resto;
        }
    }
    
    return 0;
}

int main() {
    
    int Num; //Num é a multiplicação de dois numeros primos
    int Num_pri; //Num_pri é o expoente da chave privada
    int Num_pub; //Num_pub é o expoente da chave publica
                 //OBS:pela dificuldade de escrever o codigo, por enquanto os expoentes serão os menores possíveis
                 
    int Tot; //Tot é o Totiente de Euler
    int Primo_1, Primo_2; //Esses vão vir de outro lugar, por enquanto digita eles manualmente
    int Chave_pub[2], Chave_pri[2]; //Essas são as chaves, [0] vai ser o N ou Num e [1] vai ser o expoente
    
    //------------ESSA PARTE SÓ ESTA AQUI PRA TESTE, NÃO VAI FAZER PARTE DO FINAL
    cout << "digite os dois numeros primos" << endl;
    cout << "primo 1:";
    cin >> Primo_1;
    cout << "primo 2:";
    cin >> Primo_2;
    //---------------------------------------------------------------------------
    Num = Primo_1 * Primo_2;
    
    cout << "Num criado" << endl;
    
    Chave_pub[0] = Num;
    Chave_pri[0] = Num;
        
    Tot = (Primo_1 - 1) * (Primo_2 - 1);
    
    cout << "Tot criado" << endl;
    
    int resultado_euclid = 0;
    int i = 2;
    while(resultado_euclid == 0) {
        
        resultado_euclid = Euclid(Tot, i);
        if(resultado_euclid == 0){
            i++; //i é o expoente da chave publica !NESSE WHILE APENAS!
        }
    }
    
    Num_pub = i; // agora sim, temos o expoente publico
    
    cout << "expoente publico criado" << endl;
    
    Num_pri = 2;
    
    while((Num_pub * Num_pri) % Tot != 1) {
        
        Num_pri++;
    }
    
    cout << "expoente privado criado" << endl;
    
    if((Num_pub * Num_pri) % Tot == 1) {
        
        Chave_pub[1] = Num_pub;
        Chave_pri[1] = Num_pri;
    }
    
    cout << "chave publica:(" << Num << "," << Num_pub << ")" << endl;
    cout << "chave privada:(" << Num << "," << Num_pri << ")"<< endl;
    
    return 0;
}
