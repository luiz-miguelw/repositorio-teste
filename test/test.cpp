#include <iostream>
#include <cassert>

 #include "include/bip.h"


void testSoma() {
    
    assert(soma(2, 3) == 5);
    assert(soma(-1, 1) == 0);
    assert(soma(0, 0) == 0);
    assert(soma(-2, -3) == -5);
}

int main() {
    testSoma();
    std::cout << "Todos os testes passaram!" << std::endl;
    return 0;
}