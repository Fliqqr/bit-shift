#include <unistd.h>
#include <stdint.h>

/* write to this reg for outputting strings */
#define STDOUT_REG 0x80000000
/* write test result of program to this reg */
#define RESULT_REG 0x80000004
/* write exit value of program to this reg */
#define EXIT_REG 0x80000004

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

#define GETMYTIME(_t)                                                                                                       \
    uint32_t tmp1, tmp2, tmp3;                                                                                              \
    do                                                                                                                      \
    {                                                                                                                       \
        __asm__ volatile("csrr %0, mcycleh\n\tcsrr %1, mcycle\n\tcsrr %2, mcycleh" : "=r"(tmp1), "=r"(tmp2), "=r"(tmp3) :); \
    } while (tmp1 != tmp3);                                                                                                 \
    *_t = (uint64_t)tmp1 << 32 | (uint64_t)tmp2;

uint64_t cycles;

uint64_t get_cycles()
{
    GETMYTIME(&cycles);
    return cycles;
}

void _exit(int exit_status)
{
    *(volatile int *)EXIT_REG = exit_status;
}
