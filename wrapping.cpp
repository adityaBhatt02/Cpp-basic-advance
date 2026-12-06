#include <iostream>
#include <cstdint>
#include <limits>
#include <bitset>

int main()
{
    std::uint8_t unsignedValue{ 255 };
    std::int8_t signedValue{ -5 };

    std::cout << "Unsigned value: " << static_cast<int>(unsignedValue) << '\n';

    std::cout << "Signed value: " << static_cast<int>(signedValue) << '\n';

    std::cout << "Unsigned binary: " << std::bitset<8>(unsignedValue) << '\n';

    std::cout << "Signed binary: " << std::bitset<8>(
            static_cast<unsigned char>(signedValue)
        ) << '\n';

    std::cout << "Maximum int: " << std::numeric_limits<int>::max() << '\n';

    return 0;
}