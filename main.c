#include <stdio.h>

extern long factorial(long n);

int main() {
    long n = 5;
    long result = factorial(n);
    printf("Factorial of %ld = %ld\n", n, result);
    return 0;
}
