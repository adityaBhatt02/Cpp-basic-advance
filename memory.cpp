#include <iostream>
#include <climits>

int main() {
    std::cout << "Bits per byte: " << CHAR_BIT << "\n\n";

    std::cout << "char:      " << sizeof(char) * CHAR_BIT << " bits\n";
    std::cout << "short:     " << sizeof(short) * CHAR_BIT << " bits\n";
    std::cout << "int:       " << sizeof(int) * CHAR_BIT << " bits\n";
    std::cout << "long:      " << sizeof(long) * CHAR_BIT << " bits\n";
    std::cout << "long long: " << sizeof(long long) * CHAR_BIT << " bits\n";
}


/*
-> bit, byte
-> unsigned, signed
-> unsigned, signed in c++ 
-> char, short, int, long and long long (size and CHAR_BIT)
-> fixed width using cstdint 
-> namespaces (eg, standard namespace std:: )
*/