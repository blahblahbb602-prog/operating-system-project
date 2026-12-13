// main.cpp - C++ example (Section 5.1, compiled language).
// Compile:  g++ main.cpp -o cpp_program
// Run:      ./cpp_program
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers = {1, 2, 3, 4, 5};
    int total = 0;
    std::cout << "Hello from C++!\n";
    for (int n : numbers) {
        total += n;
        std::cout << "  count so far: " << total << "\n";
    }
    std::cout << "C++ program finished successfully.\n";
    return 0;
}
