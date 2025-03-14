#include <unistd.h>

/* write to this reg for outputting strings */
#define STDOUT_REG 0x80000000
/* write test result of program to this reg */
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

// ssize_t _write(const void *ptr, size_t len)
// {
//     const void *eptr = ptr + len;
//     while (ptr != eptr)
//         *(volatile int *)STDOUT_REG = *(char *)(ptr++);
//     return len;
// }

ssize_t puts(char *char_ptr, size_t len)
{
    const char *end_ptr = char_ptr + len;

    while (char_ptr != end_ptr)
    {
        *(volatile int *)STDOUT_REG = *char_ptr;
        char_ptr++;
    }

    return len;
}
