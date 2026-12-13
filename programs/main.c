/* main.c - C example (Section 5.1, compiled language).
 * Compile:  gcc main.c -o c_program
 * Run:      ./c_program
 * GCC translates the source to a native executable first; the
 * executable is then run directly by the operating system.
 */
#include <stdio.h>

int main(void) {
    int total = 0;
    printf("Hello from C!\n");
    for (int i = 1; i <= 5; i++) {
        total += i;
        printf("  count so far: %d\n", total);
    }
    printf("C program finished successfully.\n");
    return 0; /* exit status 0 = success */
}
