#include <iostream>
#include <cstdint>

int main() {
    int number{ 300 };

    std::uint8_t a = number;
    std::uint8_t b{ static_cast<std::uint8_t>(number) };

    std::cout << static_cast<int>(a) << '\n';
    std::cout << static_cast<int>(b) << '\n';
}