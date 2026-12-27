#include <iostream>
#include <immintrin.h>
extern "C" [[nodiscard]] __m128i asmVar();

int main() {
    __m128i result = asmVar();
    int lane0 = _mm_extract_epi32(result, 0);
    int lane1 = _mm_extract_epi32(result, 1);

    std::cout << "Lane 0: " << lane0 << std::endl;
    std::cout << "Lane 1: " << lane1 << std::endl;
    return 0;
}
